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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#rotateBy0(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#rotateBy1(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#rotateBy32(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#rotateBy63(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#rotateBy64(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#rotateBy65(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#rotateByMax(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#rotateByMin(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#rotateByMinusOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#rotateSweep(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#rotl(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#rotr(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLongRotate#roundTrip(JI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy0(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy1(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy32(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy63(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy64(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy65(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateByMax(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateByMin(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateByMinusOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateSweep(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotl(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotr(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#roundTrip(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J" "spec.JdkLongRotate#rotateBy0(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J" "spec.JdkLongRotate#rotateBy0(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#rotateBy0(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotate#rotateBy0(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") "spec.JdkLongRotate#rotateBy0(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#rotateLeft(JI)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Long#rotateRight(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") "spec.JdkLongRotate#rotateBy0(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy0(J)J:0") "spec.JdkLongRotate#rotateBy0(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J" "spec.JdkLongRotate#rotateBy1(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J" "spec.JdkLongRotate#rotateBy1(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#rotateBy1(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotate#rotateBy1(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") "spec.JdkLongRotate#rotateBy1(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") "spec.JdkLongRotate#rotateBy1(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy1(J)J:0") "spec.JdkLongRotate#rotateBy1(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J" "spec.JdkLongRotate#rotateBy32(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J" "spec.JdkLongRotate#rotateBy32(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#rotateBy32(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotate#rotateBy32(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") "spec.JdkLongRotate#rotateBy32(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") "spec.JdkLongRotate#rotateBy32(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy32(J)J:0") "spec.JdkLongRotate#rotateBy32(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J" "spec.JdkLongRotate#rotateBy63(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J" "spec.JdkLongRotate#rotateBy63(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#rotateBy63(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotate#rotateBy63(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") "spec.JdkLongRotate#rotateBy63(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") "spec.JdkLongRotate#rotateBy63(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy63(J)J:0") "spec.JdkLongRotate#rotateBy63(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J" "spec.JdkLongRotate#rotateBy64(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J" "spec.JdkLongRotate#rotateBy64(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#rotateBy64(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotate#rotateBy64(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") "spec.JdkLongRotate#rotateBy64(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") "spec.JdkLongRotate#rotateBy64(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy64(J)J:0") "spec.JdkLongRotate#rotateBy64(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J" "spec.JdkLongRotate#rotateBy65(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J" "spec.JdkLongRotate#rotateBy65(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#rotateBy65(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotate#rotateBy65(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") "spec.JdkLongRotate#rotateBy65(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") "spec.JdkLongRotate#rotateBy65(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateBy65(J)J:0") "spec.JdkLongRotate#rotateBy65(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J" "spec.JdkLongRotate#rotateByMax(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J" "spec.JdkLongRotate#rotateByMax(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#rotateByMax(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotate#rotateByMax(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") "spec.JdkLongRotate#rotateByMax(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") "spec.JdkLongRotate#rotateByMax(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMax(J)J:0") "spec.JdkLongRotate#rotateByMax(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J" "spec.JdkLongRotate#rotateByMin(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J" "spec.JdkLongRotate#rotateByMin(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#rotateByMin(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotate#rotateByMin(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") "spec.JdkLongRotate#rotateByMin(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") "spec.JdkLongRotate#rotateByMin(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMin(J)J:0") "spec.JdkLongRotate#rotateByMin(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J" "spec.JdkLongRotate#rotateByMinusOne(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J" "spec.JdkLongRotate#rotateByMinusOne(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotate#rotateByMinusOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") "spec.JdkLongRotate#rotateByMinusOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") "spec.JdkLongRotate#rotateByMinusOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateByMinusOne(J)J:0") "spec.JdkLongRotate#rotateByMinusOne(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J" "spec.JdkLongRotate#rotateSweep(J)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J" "spec.JdkLongRotate#rotateSweep(J)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#rotateSweep(J)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotate#rotateSweep(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") "spec.JdkLongRotate#rotateSweep(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J") (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J" (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") "spec.JdkLongRotate#rotateSweep(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotateSweep(J)J:0") "spec.JdkLongRotate#rotateSweep(J)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#rotl(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotl(JI)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotl(JI)J" "spec.JdkLongRotate#rotl(JI)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#rotl(JI)J:0" ["java.lang.Long#rotateLeft(JI)J", "spec.JdkLongRotate#rotl(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0") "spec.JdkLongRotate#rotl(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#rotl(JI)J") (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#rotl(JI)J" (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#rotl(JI)J" (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#rotl(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#rotl(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#rotl(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0") "spec.JdkLongRotate#rotl(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotl(JI)J:0") "spec.JdkLongRotate#rotl(JI)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#rotl(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#rotr(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#rotr(JI)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#rotr(JI)J" "spec.JdkLongRotate#rotr(JI)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#rotr(JI)J:0" ["java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotate#rotr(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0") "spec.JdkLongRotate#rotr(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#rotr(JI)J") (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#rotr(JI)J" (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#rotr(JI)J" (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#rotr(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#rotr(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#rotr(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0") "spec.JdkLongRotate#rotr(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0") (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#rotr(JI)J:0") "spec.JdkLongRotate#rotr(JI)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#rotr(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J" "spec.JdkLongRotate#roundTrip(JI)J" "java.lang.Long#rotateLeft(JI)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J" "spec.JdkLongRotate#roundTrip(JI)J" "java.lang.Long#rotateRight(JI)J"

achates_tv_active_leaf "active:spec.JdkLongRotate#roundTrip(JI)J:0" ["java.lang.Long#rotateLeft(JI)J", "java.lang.Long#rotateRight(JI)J", "spec.JdkLongRotate#roundTrip(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") "spec.JdkLongRotate#roundTrip(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J") (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J" (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J" (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") "java.lang.Long#rotateLeft(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") "java.lang.Long#rotateRight(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") "spec.JdkLongRotate#roundTrip(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLongRotate#roundTrip(JI)J:0") "spec.JdkLongRotate#roundTrip(JI)J"

achates_tv_words _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongRotate.rotateSweep.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkLongRotate.rotateSweep.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkLongRotate.rotateSweep.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J" _root_.spec.JdkLongRotate.rotateBy0

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J" _root_.spec.JdkLongRotate.rotateBy1

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J" _root_.spec.JdkLongRotate.rotateBy32

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J" _root_.spec.JdkLongRotate.rotateBy63

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J" _root_.spec.JdkLongRotate.rotateBy64

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J" _root_.spec.JdkLongRotate.rotateBy65

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J" _root_.spec.JdkLongRotate.rotateByMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J" _root_.spec.JdkLongRotate.rotateByMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J" _root_.spec.JdkLongRotate.rotateByMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J" _root_.spec.JdkLongRotate.rotateSweep

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#rotl(JI)J" _root_.spec.JdkLongRotate.rotl

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#rotr(JI)J" _root_.spec.JdkLongRotate.rotr

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J" _root_.spec.JdkLongRotate.roundTrip

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy0(J)J" _root_.spec.JdkLongRotate.rotateBy0 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy0(J)J" _root_.spec.JdkLongRotate.rotateBy0 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#rotateBy0(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.rotateBy0.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#rotateBy0(J)J" _root_.spec.JdkLongRotate.rotateBy0 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy1(J)J" _root_.spec.JdkLongRotate.rotateBy1 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy1(J)J" _root_.spec.JdkLongRotate.rotateBy1 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#rotateBy1(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.rotateBy1.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#rotateBy1(J)J" _root_.spec.JdkLongRotate.rotateBy1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy32(J)J" _root_.spec.JdkLongRotate.rotateBy32 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy32(J)J" _root_.spec.JdkLongRotate.rotateBy32 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#rotateBy32(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.rotateBy32.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#rotateBy32(J)J" _root_.spec.JdkLongRotate.rotateBy32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy63(J)J" _root_.spec.JdkLongRotate.rotateBy63 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy63(J)J" _root_.spec.JdkLongRotate.rotateBy63 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#rotateBy63(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.rotateBy63.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#rotateBy63(J)J" _root_.spec.JdkLongRotate.rotateBy63 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy64(J)J" _root_.spec.JdkLongRotate.rotateBy64 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy64(J)J" _root_.spec.JdkLongRotate.rotateBy64 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#rotateBy64(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.rotateBy64.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#rotateBy64(J)J" _root_.spec.JdkLongRotate.rotateBy64 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy65(J)J" _root_.spec.JdkLongRotate.rotateBy65 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateBy65(J)J" _root_.spec.JdkLongRotate.rotateBy65 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#rotateBy65(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.rotateBy65.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#rotateBy65(J)J" _root_.spec.JdkLongRotate.rotateBy65 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateByMax(J)J" _root_.spec.JdkLongRotate.rotateByMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateByMax(J)J" _root_.spec.JdkLongRotate.rotateByMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#rotateByMax(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.rotateByMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#rotateByMax(J)J" _root_.spec.JdkLongRotate.rotateByMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateByMin(J)J" _root_.spec.JdkLongRotate.rotateByMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateByMin(J)J" _root_.spec.JdkLongRotate.rotateByMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#rotateByMin(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.rotateByMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#rotateByMin(J)J" _root_.spec.JdkLongRotate.rotateByMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateByMinusOne(J)J" _root_.spec.JdkLongRotate.rotateByMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateByMinusOne(J)J" _root_.spec.JdkLongRotate.rotateByMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#rotateByMinusOne(J)J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.rotateByMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#rotateByMinusOne(J)J" _root_.spec.JdkLongRotate.rotateByMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateSweep(J)J" _root_.spec.JdkLongRotate.rotateSweep _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotateSweep(J)J" _root_.spec.JdkLongRotate.rotateSweep _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#rotateSweep(J)J"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,op.lmul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.rotateSweep.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#rotateSweep(J)J" _root_.spec.JdkLongRotate.rotateSweep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotl(JI)J" _root_.spec.JdkLongRotate.rotl _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotl(JI)J" _root_.spec.JdkLongRotate.rotl _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#rotl(JI)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.rotl.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#rotl(JI)J" _root_.spec.JdkLongRotate.rotl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotr(JI)J" _root_.spec.JdkLongRotate.rotr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#rotr(JI)J" _root_.spec.JdkLongRotate.rotr _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#rotr(JI)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.rotr.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#rotr(JI)J" _root_.spec.JdkLongRotate.rotr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#roundTrip(JI)J" _root_.spec.JdkLongRotate.roundTrip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLongRotate#roundTrip(JI)J" _root_.spec.JdkLongRotate.roundTrip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLongRotate#roundTrip(JI)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.JdkLongRotate.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLongRotate#roundTrip(JI)J" _root_.spec.JdkLongRotate.roundTrip [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
