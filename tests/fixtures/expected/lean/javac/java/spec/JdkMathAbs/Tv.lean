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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbs#absDiff(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbs#absDiffLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbs#absI(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbs#absJ(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbs#absNegative(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbs#absNegativeLong(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbs#absOfMinInt()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbs#absOfMinLong()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbs#absOfNarrowed(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbs#absSum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbs#absSumLong([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathAbs#absTwice(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absDiff(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absDiffLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absI(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absJ(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absNegative(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absNegativeLong(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absOfMinInt()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absOfMinLong()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absOfNarrowed(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absSum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absSumLong([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbs#absDiff(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbs#absDiff(II)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbs#absDiff(II)I" "spec.JdkMathAbs#absDiff(II)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkMathAbs#absDiff(II)I:0" ["java.lang.Math#abs(I)I", "spec.JdkMathAbs#absDiff(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0") "spec.JdkMathAbs#absDiff(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbs#absDiff(II)I") (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0") (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbs#absDiff(II)I" (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbs#absDiff(II)I" (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbs#absDiff(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbs#absDiff(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbs#absDiff(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0") "spec.JdkMathAbs#absDiff(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0") (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiff(II)I:0") "spec.JdkMathAbs#absDiff(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbs#absDiff(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbs#absDiffLong(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbs#absDiffLong(JJ)J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbs#absDiffLong(JJ)J" "spec.JdkMathAbs#absDiffLong(JJ)J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:spec.JdkMathAbs#absDiffLong(JJ)J:0" ["java.lang.Math#abs(J)J", "spec.JdkMathAbs#absDiffLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0") "spec.JdkMathAbs#absDiffLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbs#absDiffLong(JJ)J") (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0") (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbs#absDiffLong(JJ)J" (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbs#absDiffLong(JJ)J" (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbs#absDiffLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbs#absDiffLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbs#absDiffLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0") "spec.JdkMathAbs#absDiffLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0") (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absDiffLong(JJ)J:0") "spec.JdkMathAbs#absDiffLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbs#absDiffLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbs#absI(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbs#absI(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbs#absI(I)I" "spec.JdkMathAbs#absI(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkMathAbs#absI(I)I:0" ["java.lang.Math#abs(I)I", "spec.JdkMathAbs#absI(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0") "spec.JdkMathAbs#absI(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbs#absI(I)I") (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0") (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbs#absI(I)I" (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbs#absI(I)I" (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbs#absI(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbs#absI(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbs#absI(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0") "spec.JdkMathAbs#absI(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0") (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absI(I)I:0") "spec.JdkMathAbs#absI(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbs#absI(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbs#absJ(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbs#absJ(J)J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbs#absJ(J)J" "spec.JdkMathAbs#absJ(J)J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:spec.JdkMathAbs#absJ(J)J:0" ["java.lang.Math#abs(J)J", "spec.JdkMathAbs#absJ(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0") "spec.JdkMathAbs#absJ(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbs#absJ(J)J") (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0") (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbs#absJ(J)J" (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbs#absJ(J)J" (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbs#absJ(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbs#absJ(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbs#absJ(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0") "spec.JdkMathAbs#absJ(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0") (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absJ(J)J:0") "spec.JdkMathAbs#absJ(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbs#absJ(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbs#absNegative(I)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbs#absNegative(I)Z" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbs#absNegative(I)Z" "spec.JdkMathAbs#absNegative(I)Z" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkMathAbs#absNegative(I)Z:0" ["java.lang.Math#abs(I)I", "spec.JdkMathAbs#absNegative(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0") "spec.JdkMathAbs#absNegative(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbs#absNegative(I)Z") (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0") (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbs#absNegative(I)Z" (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbs#absNegative(I)Z" (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbs#absNegative(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbs#absNegative(I)Z"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbs#absNegative(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0") "spec.JdkMathAbs#absNegative(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0") (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegative(I)Z:0") "spec.JdkMathAbs#absNegative(I)Z"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbs#absNegative(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbs#absNegativeLong(J)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbs#absNegativeLong(J)Z" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbs#absNegativeLong(J)Z" "spec.JdkMathAbs#absNegativeLong(J)Z" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:spec.JdkMathAbs#absNegativeLong(J)Z:0" ["java.lang.Math#abs(J)J", "spec.JdkMathAbs#absNegativeLong(J)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0") "spec.JdkMathAbs#absNegativeLong(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbs#absNegativeLong(J)Z") (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0") (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbs#absNegativeLong(J)Z" (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbs#absNegativeLong(J)Z" (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbs#absNegativeLong(J)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbs#absNegativeLong(J)Z"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbs#absNegativeLong(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0") "spec.JdkMathAbs#absNegativeLong(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0") (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absNegativeLong(J)Z:0") "spec.JdkMathAbs#absNegativeLong(J)Z"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbs#absNegativeLong(J)Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbs#absOfMinInt()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbs#absOfMinInt()I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbs#absOfMinInt()I" "spec.JdkMathAbs#absOfMinInt()I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkMathAbs#absOfMinInt()I:0" ["java.lang.Math#abs(I)I", "spec.JdkMathAbs#absOfMinInt()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0") "spec.JdkMathAbs#absOfMinInt()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbs#absOfMinInt()I") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbs#absOfMinInt()I" (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbs#absOfMinInt()I" (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbs#absOfMinInt()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbs#absOfMinInt()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbs#absOfMinInt()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0") "spec.JdkMathAbs#absOfMinInt()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinInt()I:0") "spec.JdkMathAbs#absOfMinInt()I"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbs#absOfMinInt()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbs#absOfMinLong()J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbs#absOfMinLong()J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbs#absOfMinLong()J" "spec.JdkMathAbs#absOfMinLong()J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:spec.JdkMathAbs#absOfMinLong()J:0" ["java.lang.Math#abs(J)J", "spec.JdkMathAbs#absOfMinLong()J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0") "spec.JdkMathAbs#absOfMinLong()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbs#absOfMinLong()J") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbs#absOfMinLong()J" (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbs#absOfMinLong()J" (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbs#absOfMinLong()J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbs#absOfMinLong()J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbs#absOfMinLong()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0") "spec.JdkMathAbs#absOfMinLong()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfMinLong()J:0") "spec.JdkMathAbs#absOfMinLong()J"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbs#absOfMinLong()J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbs#absOfNarrowed(I)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbs#absOfNarrowed(I)J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbs#absOfNarrowed(I)J" "spec.JdkMathAbs#absOfNarrowed(I)J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:spec.JdkMathAbs#absOfNarrowed(I)J:0" ["java.lang.Math#abs(J)J", "spec.JdkMathAbs#absOfNarrowed(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0") "spec.JdkMathAbs#absOfNarrowed(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbs#absOfNarrowed(I)J") (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0") (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbs#absOfNarrowed(I)J" (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbs#absOfNarrowed(I)J" (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbs#absOfNarrowed(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbs#absOfNarrowed(I)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbs#absOfNarrowed(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0") "spec.JdkMathAbs#absOfNarrowed(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0") (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absOfNarrowed(I)J:0") "spec.JdkMathAbs#absOfNarrowed(I)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbs#absOfNarrowed(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbs#absSum([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbs#absSum([I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbs#absSum([I)I" "spec.JdkMathAbs#absSum([I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkMathAbs#absSum([I)I:0" ["java.lang.Math#abs(I)I", "spec.JdkMathAbs#absSum([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0") "spec.JdkMathAbs#absSum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbs#absSum([I)I") (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0") (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbs#absSum([I)I" (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbs#absSum([I)I" (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbs#absSum([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbs#absSum([I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbs#absSum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0") "spec.JdkMathAbs#absSum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0") (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSum([I)I:0") "spec.JdkMathAbs#absSum([I)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbs#absSum([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbs#absSumLong([J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbs#absSumLong([J)J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbs#absSumLong([J)J" "spec.JdkMathAbs#absSumLong([J)J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:spec.JdkMathAbs#absSumLong([J)J:0" ["java.lang.Math#abs(J)J", "spec.JdkMathAbs#absSumLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0") "spec.JdkMathAbs#absSumLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbs#absSumLong([J)J") (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0") (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbs#absSumLong([J)J" (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbs#absSumLong([J)J" (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbs#absSumLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbs#absSumLong([J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbs#absSumLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0") "spec.JdkMathAbs#absSumLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0") (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absSumLong([J)J:0") "spec.JdkMathAbs#absSumLong([J)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbs#absSumLong([J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathAbs#absTwice(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathAbs#absTwice(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathAbs#absTwice(I)I" "spec.JdkMathAbs#absTwice(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkMathAbs#absTwice(I)I:0" ["java.lang.Math#abs(I)I", "spec.JdkMathAbs#absTwice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0") "spec.JdkMathAbs#absTwice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathAbs#absTwice(I)I") (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0") (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathAbs#absTwice(I)I" (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathAbs#absTwice(I)I" (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathAbs#absTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathAbs#absTwice(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathAbs#absTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0") "spec.JdkMathAbs#absTwice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0") (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathAbs#absTwice(I)I:0") "spec.JdkMathAbs#absTwice(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathAbs#absTwice(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathAbs.absSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkMathAbs.absSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathAbs.absSum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathAbs.absSumLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkMathAbs.absSumLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathAbs.absSumLong.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbs#absDiff(II)I" _root_.spec.JdkMathAbs.absDiff

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbs#absDiffLong(JJ)J" _root_.spec.JdkMathAbs.absDiffLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbs#absI(I)I" _root_.spec.JdkMathAbs.absI

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbs#absJ(J)J" _root_.spec.JdkMathAbs.absJ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbs#absNegative(I)Z" _root_.spec.JdkMathAbs.absNegative

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbs#absNegativeLong(J)Z" _root_.spec.JdkMathAbs.absNegativeLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbs#absOfMinInt()I" _root_.spec.JdkMathAbs.absOfMinInt

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbs#absOfMinLong()J" _root_.spec.JdkMathAbs.absOfMinLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbs#absOfNarrowed(I)J" _root_.spec.JdkMathAbs.absOfNarrowed

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbs#absSum([I)I" _root_.spec.JdkMathAbs.absSum

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbs#absSumLong([J)J" _root_.spec.JdkMathAbs.absSumLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathAbs#absTwice(I)I" _root_.spec.JdkMathAbs.absTwice

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absDiff(II)I" _root_.spec.JdkMathAbs.absDiff _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absDiff(II)I" _root_.spec.JdkMathAbs.absDiff _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbs#absDiff(II)I"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathAbs.absDiff.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbs#absDiff(II)I" _root_.spec.JdkMathAbs.absDiff [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absDiffLong(JJ)J" _root_.spec.JdkMathAbs.absDiffLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absDiffLong(JJ)J" _root_.spec.JdkMathAbs.absDiffLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbs#absDiffLong(JJ)J"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.lsub,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathAbs.absDiffLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbs#absDiffLong(JJ)J" _root_.spec.JdkMathAbs.absDiffLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absI(I)I" _root_.spec.JdkMathAbs.absI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absI(I)I" _root_.spec.JdkMathAbs.absI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbs#absI(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathAbs.absI.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbs#absI(I)I" _root_.spec.JdkMathAbs.absI [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absJ(J)J" _root_.spec.JdkMathAbs.absJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absJ(J)J" _root_.spec.JdkMathAbs.absJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbs#absJ(J)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathAbs.absJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbs#absJ(J)J" _root_.spec.JdkMathAbs.absJ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absNegative(I)Z" _root_.spec.JdkMathAbs.absNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absNegative(I)Z" _root_.spec.JdkMathAbs.absNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbs#absNegative(I)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.JdkMathAbs.absNegative.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbs#absNegative(I)Z" _root_.spec.JdkMathAbs.absNegative [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absNegativeLong(J)Z" _root_.spec.JdkMathAbs.absNegativeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absNegativeLong(J)Z" _root_.spec.JdkMathAbs.absNegativeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbs#absNegativeLong(J)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.JdkMathAbs.absNegativeLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbs#absNegativeLong(J)Z" _root_.spec.JdkMathAbs.absNegativeLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absOfMinInt()I" _root_.spec.JdkMathAbs.absOfMinInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absOfMinInt()I" _root_.spec.JdkMathAbs.absOfMinInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbs#absOfMinInt()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathAbs.absOfMinInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbs#absOfMinInt()I" _root_.spec.JdkMathAbs.absOfMinInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absOfMinLong()J" _root_.spec.JdkMathAbs.absOfMinLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absOfMinLong()J" _root_.spec.JdkMathAbs.absOfMinLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbs#absOfMinLong()J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathAbs.absOfMinLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbs#absOfMinLong()J" _root_.spec.JdkMathAbs.absOfMinLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absOfNarrowed(I)J" _root_.spec.JdkMathAbs.absOfNarrowed _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absOfNarrowed(I)J" _root_.spec.JdkMathAbs.absOfNarrowed _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbs#absOfNarrowed(I)J"
-- tv-kinds: call.jdk,expr.conv,expr.load,op.i2l,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkMathAbs.absOfNarrowed.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbs#absOfNarrowed(I)J" _root_.spec.JdkMathAbs.absOfNarrowed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absSum([I)I" _root_.spec.JdkMathAbs.absSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absSum([I)I" _root_.spec.JdkMathAbs.absSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbs#absSum([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkMathAbs.absSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbs#absSum([I)I" _root_.spec.JdkMathAbs.absSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absSumLong([J)J" _root_.spec.JdkMathAbs.absSumLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absSumLong([J)J" _root_.spec.JdkMathAbs.absSumLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbs#absSumLong([J)J"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkMathAbs.absSumLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbs#absSumLong([J)J" _root_.spec.JdkMathAbs.absSumLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absTwice(I)I" _root_.spec.JdkMathAbs.absTwice _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathAbs#absTwice(I)I" _root_.spec.JdkMathAbs.absTwice _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathAbs#absTwice(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathAbs.absTwice.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathAbs#absTwice(I)I" _root_.spec.JdkMathAbs.absTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
