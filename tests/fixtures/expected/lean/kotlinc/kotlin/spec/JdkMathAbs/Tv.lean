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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#abs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#abs(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbsKt#absDiff(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbsKt#absDiffLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbsKt#absI(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbsKt#absJ(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbsKt#absNegative(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbsKt#absNegativeLong(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbsKt#absOfMinInt()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbsKt#absOfMinLong()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbsKt#absOfNarrowed(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbsKt#absSum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbsKt#absSumLong([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbsKt#absTwice(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absDiff(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absDiffLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absI(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absJ(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absNegative(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absNegativeLong(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absOfMinInt()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absOfMinLong()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absOfNarrowed(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absSum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absSumLong([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbsKt#absDiff(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbsKt#absDiff(II)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbsKt#absDiff(II)I" "spec.JdkMathAbsKt#absDiff(II)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkMathAbsKt#absDiff(II)I:0" ["java.lang.Math#abs(I)I", "spec.JdkMathAbsKt#absDiff(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0") "spec.JdkMathAbsKt#absDiff(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbsKt#absDiff(II)I") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbsKt#absDiff(II)I" (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbsKt#absDiff(II)I" (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbsKt#absDiff(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbsKt#absDiff(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbsKt#absDiff(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0") "spec.JdkMathAbsKt#absDiff(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiff(II)I:0") "spec.JdkMathAbsKt#absDiff(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbsKt#absDiff(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbsKt#absDiffLong(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbsKt#absDiffLong(JJ)J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbsKt#absDiffLong(JJ)J" "spec.JdkMathAbsKt#absDiffLong(JJ)J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0" ["java.lang.Math#abs(J)J", "spec.JdkMathAbsKt#absDiffLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0") "spec.JdkMathAbsKt#absDiffLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbsKt#absDiffLong(JJ)J") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbsKt#absDiffLong(JJ)J" (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbsKt#absDiffLong(JJ)J" (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbsKt#absDiffLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbsKt#absDiffLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbsKt#absDiffLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0") "spec.JdkMathAbsKt#absDiffLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absDiffLong(JJ)J:0") "spec.JdkMathAbsKt#absDiffLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbsKt#absDiffLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbsKt#absI(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbsKt#absI(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbsKt#absI(I)I" "spec.JdkMathAbsKt#absI(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkMathAbsKt#absI(I)I:0" ["java.lang.Math#abs(I)I", "spec.JdkMathAbsKt#absI(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0") "spec.JdkMathAbsKt#absI(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbsKt#absI(I)I") (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbsKt#absI(I)I" (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbsKt#absI(I)I" (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbsKt#absI(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbsKt#absI(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbsKt#absI(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0") "spec.JdkMathAbsKt#absI(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absI(I)I:0") "spec.JdkMathAbsKt#absI(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbsKt#absI(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbsKt#absJ(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbsKt#absJ(J)J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbsKt#absJ(J)J" "spec.JdkMathAbsKt#absJ(J)J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:spec.JdkMathAbsKt#absJ(J)J:0" ["java.lang.Math#abs(J)J", "spec.JdkMathAbsKt#absJ(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0") "spec.JdkMathAbsKt#absJ(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbsKt#absJ(J)J") (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbsKt#absJ(J)J" (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbsKt#absJ(J)J" (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbsKt#absJ(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbsKt#absJ(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbsKt#absJ(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0") "spec.JdkMathAbsKt#absJ(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absJ(J)J:0") "spec.JdkMathAbsKt#absJ(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbsKt#absJ(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbsKt#absNegative(I)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbsKt#absNegative(I)Z" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbsKt#absNegative(I)Z" "spec.JdkMathAbsKt#absNegative(I)Z" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkMathAbsKt#absNegative(I)Z:0" ["java.lang.Math#abs(I)I", "spec.JdkMathAbsKt#absNegative(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0") "spec.JdkMathAbsKt#absNegative(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbsKt#absNegative(I)Z") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbsKt#absNegative(I)Z" (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbsKt#absNegative(I)Z" (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbsKt#absNegative(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbsKt#absNegative(I)Z"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbsKt#absNegative(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0") "spec.JdkMathAbsKt#absNegative(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegative(I)Z:0") "spec.JdkMathAbsKt#absNegative(I)Z"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbsKt#absNegative(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbsKt#absNegativeLong(J)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbsKt#absNegativeLong(J)Z" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbsKt#absNegativeLong(J)Z" "spec.JdkMathAbsKt#absNegativeLong(J)Z" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0" ["java.lang.Math#abs(J)J", "spec.JdkMathAbsKt#absNegativeLong(J)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0") "spec.JdkMathAbsKt#absNegativeLong(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbsKt#absNegativeLong(J)Z") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbsKt#absNegativeLong(J)Z" (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbsKt#absNegativeLong(J)Z" (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbsKt#absNegativeLong(J)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbsKt#absNegativeLong(J)Z"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbsKt#absNegativeLong(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0") "spec.JdkMathAbsKt#absNegativeLong(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absNegativeLong(J)Z:0") "spec.JdkMathAbsKt#absNegativeLong(J)Z"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbsKt#absNegativeLong(J)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinInt()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinInt()I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinInt()I" "spec.JdkMathAbsKt#absOfMinInt()I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkMathAbsKt#absOfMinInt()I:0" ["java.lang.Math#abs(I)I", "spec.JdkMathAbsKt#absOfMinInt()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0") "spec.JdkMathAbsKt#absOfMinInt()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinInt()I") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinInt()I" (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinInt()I" (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinInt()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinInt()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinInt()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0") "spec.JdkMathAbsKt#absOfMinInt()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinInt()I:0") "spec.JdkMathAbsKt#absOfMinInt()I"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinInt()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinLong()J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinLong()J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinLong()J" "spec.JdkMathAbsKt#absOfMinLong()J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:spec.JdkMathAbsKt#absOfMinLong()J:0" ["java.lang.Math#abs(J)J", "spec.JdkMathAbsKt#absOfMinLong()J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0") "spec.JdkMathAbsKt#absOfMinLong()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinLong()J") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinLong()J" (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinLong()J" (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinLong()J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinLong()J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinLong()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0") "spec.JdkMathAbsKt#absOfMinLong()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfMinLong()J:0") "spec.JdkMathAbsKt#absOfMinLong()J"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinLong()J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbsKt#absOfNarrowed(I)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbsKt#absOfNarrowed(I)J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbsKt#absOfNarrowed(I)J" "spec.JdkMathAbsKt#absOfNarrowed(I)J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0" ["java.lang.Math#abs(J)J", "spec.JdkMathAbsKt#absOfNarrowed(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0") "spec.JdkMathAbsKt#absOfNarrowed(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbsKt#absOfNarrowed(I)J") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbsKt#absOfNarrowed(I)J" (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbsKt#absOfNarrowed(I)J" (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbsKt#absOfNarrowed(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbsKt#absOfNarrowed(I)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbsKt#absOfNarrowed(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0") "spec.JdkMathAbsKt#absOfNarrowed(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absOfNarrowed(I)J:0") "spec.JdkMathAbsKt#absOfNarrowed(I)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbsKt#absOfNarrowed(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbsKt#absSum([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbsKt#absSum([I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbsKt#absSum([I)I" "spec.JdkMathAbsKt#absSum([I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkMathAbsKt#absSum([I)I:0" ["java.lang.Math#abs(I)I", "spec.JdkMathAbsKt#absSum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0") "spec.JdkMathAbsKt#absSum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbsKt#absSum([I)I") (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbsKt#absSum([I)I" (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbsKt#absSum([I)I" (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbsKt#absSum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbsKt#absSum([I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbsKt#absSum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0") "spec.JdkMathAbsKt#absSum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSum([I)I:0") "spec.JdkMathAbsKt#absSum([I)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbsKt#absSum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbsKt#absSumLong([J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbsKt#absSumLong([J)J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbsKt#absSumLong([J)J" "spec.JdkMathAbsKt#absSumLong([J)J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:spec.JdkMathAbsKt#absSumLong([J)J:0" ["java.lang.Math#abs(J)J", "spec.JdkMathAbsKt#absSumLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0") "spec.JdkMathAbsKt#absSumLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbsKt#absSumLong([J)J") (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbsKt#absSumLong([J)J" (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbsKt#absSumLong([J)J" (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbsKt#absSumLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbsKt#absSumLong([J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbsKt#absSumLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0") "spec.JdkMathAbsKt#absSumLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absSumLong([J)J:0") "spec.JdkMathAbsKt#absSumLong([J)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbsKt#absSumLong([J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbsKt#absTwice(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbsKt#absTwice(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbsKt#absTwice(I)I" "spec.JdkMathAbsKt#absTwice(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkMathAbsKt#absTwice(I)I:0" ["java.lang.Math#abs(I)I", "spec.JdkMathAbsKt#absTwice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0") "spec.JdkMathAbsKt#absTwice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbsKt#absTwice(I)I") (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbsKt#absTwice(I)I" (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbsKt#absTwice(I)I" (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbsKt#absTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbsKt#absTwice(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbsKt#absTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0") "spec.JdkMathAbsKt#absTwice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0") (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbsKt#absTwice(I)I:0") "spec.JdkMathAbsKt#absTwice(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbsKt#absTwice(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathAbsKt.absSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkMathAbsKt.absSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathAbsKt.absSum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathAbsKt.absSumLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkMathAbsKt.absSumLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathAbsKt.absSumLong.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbsKt#absDiff(II)I" _root_.spec.JdkMathAbsKt.absDiff

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbsKt#absDiffLong(JJ)J" _root_.spec.JdkMathAbsKt.absDiffLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbsKt#absI(I)I" _root_.spec.JdkMathAbsKt.absI

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbsKt#absJ(J)J" _root_.spec.JdkMathAbsKt.absJ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbsKt#absNegative(I)Z" _root_.spec.JdkMathAbsKt.absNegative

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbsKt#absNegativeLong(J)Z" _root_.spec.JdkMathAbsKt.absNegativeLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinInt()I" _root_.spec.JdkMathAbsKt.absOfMinInt

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinLong()J" _root_.spec.JdkMathAbsKt.absOfMinLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbsKt#absOfNarrowed(I)J" _root_.spec.JdkMathAbsKt.absOfNarrowed

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbsKt#absSum([I)I" _root_.spec.JdkMathAbsKt.absSum

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbsKt#absSumLong([J)J" _root_.spec.JdkMathAbsKt.absSumLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbsKt#absTwice(I)I" _root_.spec.JdkMathAbsKt.absTwice

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absDiff(II)I" _root_.spec.JdkMathAbsKt.absDiff _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absDiff(II)I" _root_.spec.JdkMathAbsKt.absDiff _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbsKt#absDiff(II)I"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathAbsKt.absDiff.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbsKt#absDiff(II)I" _root_.spec.JdkMathAbsKt.absDiff [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absDiffLong(JJ)J" _root_.spec.JdkMathAbsKt.absDiffLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absDiffLong(JJ)J" _root_.spec.JdkMathAbsKt.absDiffLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbsKt#absDiffLong(JJ)J"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.lsub,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathAbsKt.absDiffLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbsKt#absDiffLong(JJ)J" _root_.spec.JdkMathAbsKt.absDiffLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absI(I)I" _root_.spec.JdkMathAbsKt.absI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absI(I)I" _root_.spec.JdkMathAbsKt.absI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbsKt#absI(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathAbsKt.absI.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbsKt#absI(I)I" _root_.spec.JdkMathAbsKt.absI [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absJ(J)J" _root_.spec.JdkMathAbsKt.absJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absJ(J)J" _root_.spec.JdkMathAbsKt.absJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbsKt#absJ(J)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathAbsKt.absJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbsKt#absJ(J)J" _root_.spec.JdkMathAbsKt.absJ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absNegative(I)Z" _root_.spec.JdkMathAbsKt.absNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absNegative(I)Z" _root_.spec.JdkMathAbsKt.absNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbsKt#absNegative(I)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.JdkMathAbsKt.absNegative.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbsKt#absNegative(I)Z" _root_.spec.JdkMathAbsKt.absNegative [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absNegativeLong(J)Z" _root_.spec.JdkMathAbsKt.absNegativeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absNegativeLong(J)Z" _root_.spec.JdkMathAbsKt.absNegativeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbsKt#absNegativeLong(J)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.JdkMathAbsKt.absNegativeLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbsKt#absNegativeLong(J)Z" _root_.spec.JdkMathAbsKt.absNegativeLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absOfMinInt()I" _root_.spec.JdkMathAbsKt.absOfMinInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absOfMinInt()I" _root_.spec.JdkMathAbsKt.absOfMinInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbsKt#absOfMinInt()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathAbsKt.absOfMinInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinInt()I" _root_.spec.JdkMathAbsKt.absOfMinInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absOfMinLong()J" _root_.spec.JdkMathAbsKt.absOfMinLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absOfMinLong()J" _root_.spec.JdkMathAbsKt.absOfMinLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbsKt#absOfMinLong()J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathAbsKt.absOfMinLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbsKt#absOfMinLong()J" _root_.spec.JdkMathAbsKt.absOfMinLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absOfNarrowed(I)J" _root_.spec.JdkMathAbsKt.absOfNarrowed _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absOfNarrowed(I)J" _root_.spec.JdkMathAbsKt.absOfNarrowed _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbsKt#absOfNarrowed(I)J"
-- tv-kinds: call.jdk,expr.conv,expr.load,op.i2l,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkMathAbsKt.absOfNarrowed.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbsKt#absOfNarrowed(I)J" _root_.spec.JdkMathAbsKt.absOfNarrowed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absSum([I)I" _root_.spec.JdkMathAbsKt.absSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absSum([I)I" _root_.spec.JdkMathAbsKt.absSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbsKt#absSum([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkMathAbsKt.absSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbsKt#absSum([I)I" _root_.spec.JdkMathAbsKt.absSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absSumLong([J)J" _root_.spec.JdkMathAbsKt.absSumLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absSumLong([J)J" _root_.spec.JdkMathAbsKt.absSumLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbsKt#absSumLong([J)J"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkMathAbsKt.absSumLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbsKt#absSumLong([J)J" _root_.spec.JdkMathAbsKt.absSumLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absTwice(I)I" _root_.spec.JdkMathAbsKt.absTwice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbsKt#absTwice(I)I" _root_.spec.JdkMathAbsKt.absTwice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbsKt#absTwice(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathAbsKt.absTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbsKt#absTwice(I)I" _root_.spec.JdkMathAbsKt.absTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
