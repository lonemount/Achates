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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Long#rotateLeft(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Long#rotateRight(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#rotateBy0(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#rotateBy1(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#rotateBy32(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#rotateBy63(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#rotateBy64(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#rotateBy65(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#rotateByMax(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#rotateByMin(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#rotateByMinusOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#rotateSweep(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#rotl(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#rotr(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotateKt#roundTrip(JI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy0(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy1(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy32(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy63(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy64(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy65(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateByMax(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateByMin(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateByMinusOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateSweep(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotl(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotr(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#roundTrip(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J" "spec.JdkLongRotateKt#rotateBy0(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J" "spec.JdkLongRotateKt#rotateBy0(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#rotateBy0(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotateKt#rotateBy0(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") "spec.JdkLongRotateKt#rotateBy0(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#rotateLeft(JI)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#rotateRight(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") "spec.JdkLongRotateKt#rotateBy0(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy0(J)J:0") "spec.JdkLongRotateKt#rotateBy0(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J" "spec.JdkLongRotateKt#rotateBy1(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J" "spec.JdkLongRotateKt#rotateBy1(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#rotateBy1(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotateKt#rotateBy1(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") "spec.JdkLongRotateKt#rotateBy1(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") "spec.JdkLongRotateKt#rotateBy1(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy1(J)J:0") "spec.JdkLongRotateKt#rotateBy1(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J" "spec.JdkLongRotateKt#rotateBy32(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J" "spec.JdkLongRotateKt#rotateBy32(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#rotateBy32(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotateKt#rotateBy32(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") "spec.JdkLongRotateKt#rotateBy32(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") "spec.JdkLongRotateKt#rotateBy32(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy32(J)J:0") "spec.JdkLongRotateKt#rotateBy32(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J" "spec.JdkLongRotateKt#rotateBy63(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J" "spec.JdkLongRotateKt#rotateBy63(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#rotateBy63(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotateKt#rotateBy63(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") "spec.JdkLongRotateKt#rotateBy63(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") "spec.JdkLongRotateKt#rotateBy63(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy63(J)J:0") "spec.JdkLongRotateKt#rotateBy63(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J" "spec.JdkLongRotateKt#rotateBy64(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J" "spec.JdkLongRotateKt#rotateBy64(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#rotateBy64(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotateKt#rotateBy64(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") "spec.JdkLongRotateKt#rotateBy64(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") "spec.JdkLongRotateKt#rotateBy64(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy64(J)J:0") "spec.JdkLongRotateKt#rotateBy64(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J" "spec.JdkLongRotateKt#rotateBy65(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J" "spec.JdkLongRotateKt#rotateBy65(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#rotateBy65(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotateKt#rotateBy65(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") "spec.JdkLongRotateKt#rotateBy65(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") "spec.JdkLongRotateKt#rotateBy65(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateBy65(J)J:0") "spec.JdkLongRotateKt#rotateBy65(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J" "spec.JdkLongRotateKt#rotateByMax(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J" "spec.JdkLongRotateKt#rotateByMax(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#rotateByMax(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotateKt#rotateByMax(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") "spec.JdkLongRotateKt#rotateByMax(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") "spec.JdkLongRotateKt#rotateByMax(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMax(J)J:0") "spec.JdkLongRotateKt#rotateByMax(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J" "spec.JdkLongRotateKt#rotateByMin(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J" "spec.JdkLongRotateKt#rotateByMin(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#rotateByMin(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotateKt#rotateByMin(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") "spec.JdkLongRotateKt#rotateByMin(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") "spec.JdkLongRotateKt#rotateByMin(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMin(J)J:0") "spec.JdkLongRotateKt#rotateByMin(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J" "spec.JdkLongRotateKt#rotateByMinusOne(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J" "spec.JdkLongRotateKt#rotateByMinusOne(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotateKt#rotateByMinusOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") "spec.JdkLongRotateKt#rotateByMinusOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") "spec.JdkLongRotateKt#rotateByMinusOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateByMinusOne(J)J:0") "spec.JdkLongRotateKt#rotateByMinusOne(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J" "spec.JdkLongRotateKt#rotateSweep(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J" "spec.JdkLongRotateKt#rotateSweep(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#rotateSweep(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotateKt#rotateSweep(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") "spec.JdkLongRotateKt#rotateSweep(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") "spec.JdkLongRotateKt#rotateSweep(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotateSweep(J)J:0") "spec.JdkLongRotateKt#rotateSweep(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#rotl(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotl(JI)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotl(JI)J" "spec.JdkLongRotateKt#rotl(JI)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#rotl(JI)J:0" ["java.lang.Long#rotateLeft(JI)J", "spec.JdkLongRotateKt#rotl(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0") "spec.JdkLongRotateKt#rotl(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#rotl(JI)J") (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#rotl(JI)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#rotl(JI)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotl(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotl(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#rotl(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0") "spec.JdkLongRotateKt#rotl(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotl(JI)J:0") "spec.JdkLongRotateKt#rotl(JI)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#rotl(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#rotr(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#rotr(JI)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#rotr(JI)J" "spec.JdkLongRotateKt#rotr(JI)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#rotr(JI)J:0" ["java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotateKt#rotr(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0") "spec.JdkLongRotateKt#rotr(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#rotr(JI)J") (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#rotr(JI)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#rotr(JI)J" (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotr(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#rotr(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#rotr(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0") "spec.JdkLongRotateKt#rotr(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#rotr(JI)J:0") "spec.JdkLongRotateKt#rotr(JI)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#rotr(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J" "spec.JdkLongRotateKt#roundTrip(JI)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J" "spec.JdkLongRotateKt#roundTrip(JI)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotateKt#roundTrip(JI)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotateKt#roundTrip(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") "spec.JdkLongRotateKt#roundTrip(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J") (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J" (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J" (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") "spec.JdkLongRotateKt#roundTrip(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotateKt#roundTrip(JI)J:0") "spec.JdkLongRotateKt#roundTrip(JI)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongRotateKt.rotateSweep.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongRotateKt.rotateSweep.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongRotateKt.rotateSweep.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J" _root_.spec.JdkLongRotateKt.rotateBy0

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J" _root_.spec.JdkLongRotateKt.rotateBy1

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J" _root_.spec.JdkLongRotateKt.rotateBy32

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J" _root_.spec.JdkLongRotateKt.rotateBy63

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J" _root_.spec.JdkLongRotateKt.rotateBy64

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J" _root_.spec.JdkLongRotateKt.rotateBy65

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J" _root_.spec.JdkLongRotateKt.rotateByMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J" _root_.spec.JdkLongRotateKt.rotateByMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J" _root_.spec.JdkLongRotateKt.rotateByMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J" _root_.spec.JdkLongRotateKt.rotateSweep

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#rotl(JI)J" _root_.spec.JdkLongRotateKt.rotl

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#rotr(JI)J" _root_.spec.JdkLongRotateKt.rotr

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J" _root_.spec.JdkLongRotateKt.roundTrip

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy0(J)J" _root_.spec.JdkLongRotateKt.rotateBy0 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy0(J)J" _root_.spec.JdkLongRotateKt.rotateBy0 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#rotateBy0(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.rotateBy0.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy0(J)J" _root_.spec.JdkLongRotateKt.rotateBy0 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy1(J)J" _root_.spec.JdkLongRotateKt.rotateBy1 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy1(J)J" _root_.spec.JdkLongRotateKt.rotateBy1 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#rotateBy1(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.rotateBy1.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy1(J)J" _root_.spec.JdkLongRotateKt.rotateBy1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy32(J)J" _root_.spec.JdkLongRotateKt.rotateBy32 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy32(J)J" _root_.spec.JdkLongRotateKt.rotateBy32 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#rotateBy32(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.rotateBy32.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy32(J)J" _root_.spec.JdkLongRotateKt.rotateBy32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy63(J)J" _root_.spec.JdkLongRotateKt.rotateBy63 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy63(J)J" _root_.spec.JdkLongRotateKt.rotateBy63 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#rotateBy63(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.rotateBy63.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy63(J)J" _root_.spec.JdkLongRotateKt.rotateBy63 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy64(J)J" _root_.spec.JdkLongRotateKt.rotateBy64 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy64(J)J" _root_.spec.JdkLongRotateKt.rotateBy64 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#rotateBy64(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.rotateBy64.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy64(J)J" _root_.spec.JdkLongRotateKt.rotateBy64 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy65(J)J" _root_.spec.JdkLongRotateKt.rotateBy65 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateBy65(J)J" _root_.spec.JdkLongRotateKt.rotateBy65 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#rotateBy65(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.rotateBy65.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#rotateBy65(J)J" _root_.spec.JdkLongRotateKt.rotateBy65 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateByMax(J)J" _root_.spec.JdkLongRotateKt.rotateByMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateByMax(J)J" _root_.spec.JdkLongRotateKt.rotateByMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#rotateByMax(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.rotateByMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMax(J)J" _root_.spec.JdkLongRotateKt.rotateByMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateByMin(J)J" _root_.spec.JdkLongRotateKt.rotateByMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateByMin(J)J" _root_.spec.JdkLongRotateKt.rotateByMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#rotateByMin(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.rotateByMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMin(J)J" _root_.spec.JdkLongRotateKt.rotateByMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateByMinusOne(J)J" _root_.spec.JdkLongRotateKt.rotateByMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateByMinusOne(J)J" _root_.spec.JdkLongRotateKt.rotateByMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#rotateByMinusOne(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.rotateByMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#rotateByMinusOne(J)J" _root_.spec.JdkLongRotateKt.rotateByMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateSweep(J)J" _root_.spec.JdkLongRotateKt.rotateSweep _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotateSweep(J)J" _root_.spec.JdkLongRotateKt.rotateSweep _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#rotateSweep(J)J"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,op.lmul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.rotateSweep.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#rotateSweep(J)J" _root_.spec.JdkLongRotateKt.rotateSweep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotl(JI)J" _root_.spec.JdkLongRotateKt.rotl _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotl(JI)J" _root_.spec.JdkLongRotateKt.rotl _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#rotl(JI)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.rotl.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#rotl(JI)J" _root_.spec.JdkLongRotateKt.rotl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotr(JI)J" _root_.spec.JdkLongRotateKt.rotr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#rotr(JI)J" _root_.spec.JdkLongRotateKt.rotr _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#rotr(JI)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.rotr.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#rotr(JI)J" _root_.spec.JdkLongRotateKt.rotr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#roundTrip(JI)J" _root_.spec.JdkLongRotateKt.roundTrip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotateKt#roundTrip(JI)J" _root_.spec.JdkLongRotateKt.roundTrip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotateKt#roundTrip(JI)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotateKt.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotateKt#roundTrip(JI)J" _root_.spec.JdkLongRotateKt.roundTrip [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
