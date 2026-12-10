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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#rotateLeft(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#rotateRight(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntRotateKt#rotateBy0(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntRotateKt#rotateBy1(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntRotateKt#rotateBy31(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntRotateKt#rotateBy32(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntRotateKt#rotateBy33(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntRotateKt#rotateByMax(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntRotateKt#rotateByMin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntRotateKt#rotateByMinusOne(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntRotateKt#rotateSweep(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntRotateKt#rotl(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntRotateKt#rotr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkIntRotateKt#roundTrip(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy0(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy1(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy31(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy32(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy33(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateByMax(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateByMin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateByMinusOne(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateSweep(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotl(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#roundTrip(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I" "spec.JdkIntRotateKt#rotateBy0(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I" "spec.JdkIntRotateKt#rotateBy0(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_active_leaf "active:spec.JdkIntRotateKt#rotateBy0(I)I:0" ["java.lang.Integer#rotateLeft(II)I", "java.lang.Integer#rotateRight(II)I", "spec.JdkIntRotateKt#rotateBy0(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#rotateRight(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") "spec.JdkIntRotateKt#rotateBy0(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#rotateLeft(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#rotateRight(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") "spec.JdkIntRotateKt#rotateBy0(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy0(I)I:0") "spec.JdkIntRotateKt#rotateBy0(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I" "spec.JdkIntRotateKt#rotateBy1(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I" "spec.JdkIntRotateKt#rotateBy1(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_active_leaf "active:spec.JdkIntRotateKt#rotateBy1(I)I:0" ["java.lang.Integer#rotateLeft(II)I", "java.lang.Integer#rotateRight(II)I", "spec.JdkIntRotateKt#rotateBy1(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") "spec.JdkIntRotateKt#rotateBy1(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") "spec.JdkIntRotateKt#rotateBy1(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy1(I)I:0") "spec.JdkIntRotateKt#rotateBy1(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I" "spec.JdkIntRotateKt#rotateBy31(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I" "spec.JdkIntRotateKt#rotateBy31(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_active_leaf "active:spec.JdkIntRotateKt#rotateBy31(I)I:0" ["java.lang.Integer#rotateLeft(II)I", "java.lang.Integer#rotateRight(II)I", "spec.JdkIntRotateKt#rotateBy31(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") "spec.JdkIntRotateKt#rotateBy31(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") "spec.JdkIntRotateKt#rotateBy31(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy31(I)I:0") "spec.JdkIntRotateKt#rotateBy31(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I" "spec.JdkIntRotateKt#rotateBy32(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I" "spec.JdkIntRotateKt#rotateBy32(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_active_leaf "active:spec.JdkIntRotateKt#rotateBy32(I)I:0" ["java.lang.Integer#rotateLeft(II)I", "java.lang.Integer#rotateRight(II)I", "spec.JdkIntRotateKt#rotateBy32(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") "spec.JdkIntRotateKt#rotateBy32(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") "spec.JdkIntRotateKt#rotateBy32(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy32(I)I:0") "spec.JdkIntRotateKt#rotateBy32(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I" "spec.JdkIntRotateKt#rotateBy33(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I" "spec.JdkIntRotateKt#rotateBy33(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_active_leaf "active:spec.JdkIntRotateKt#rotateBy33(I)I:0" ["java.lang.Integer#rotateLeft(II)I", "java.lang.Integer#rotateRight(II)I", "spec.JdkIntRotateKt#rotateBy33(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") "spec.JdkIntRotateKt#rotateBy33(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") "spec.JdkIntRotateKt#rotateBy33(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateBy33(I)I:0") "spec.JdkIntRotateKt#rotateBy33(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I" "spec.JdkIntRotateKt#rotateByMax(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I" "spec.JdkIntRotateKt#rotateByMax(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_active_leaf "active:spec.JdkIntRotateKt#rotateByMax(I)I:0" ["java.lang.Integer#rotateLeft(II)I", "java.lang.Integer#rotateRight(II)I", "spec.JdkIntRotateKt#rotateByMax(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") "spec.JdkIntRotateKt#rotateByMax(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") "spec.JdkIntRotateKt#rotateByMax(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMax(I)I:0") "spec.JdkIntRotateKt#rotateByMax(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I" "spec.JdkIntRotateKt#rotateByMin(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I" "spec.JdkIntRotateKt#rotateByMin(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_active_leaf "active:spec.JdkIntRotateKt#rotateByMin(I)I:0" ["java.lang.Integer#rotateLeft(II)I", "java.lang.Integer#rotateRight(II)I", "spec.JdkIntRotateKt#rotateByMin(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") "spec.JdkIntRotateKt#rotateByMin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") "spec.JdkIntRotateKt#rotateByMin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMin(I)I:0") "spec.JdkIntRotateKt#rotateByMin(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I" "spec.JdkIntRotateKt#rotateByMinusOne(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I" "spec.JdkIntRotateKt#rotateByMinusOne(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_active_leaf "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0" ["java.lang.Integer#rotateLeft(II)I", "java.lang.Integer#rotateRight(II)I", "spec.JdkIntRotateKt#rotateByMinusOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") "spec.JdkIntRotateKt#rotateByMinusOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") "spec.JdkIntRotateKt#rotateByMinusOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateByMinusOne(I)I:0") "spec.JdkIntRotateKt#rotateByMinusOne(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I" "spec.JdkIntRotateKt#rotateSweep(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I" "spec.JdkIntRotateKt#rotateSweep(I)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_active_leaf "active:spec.JdkIntRotateKt#rotateSweep(I)I:0" ["java.lang.Integer#rotateLeft(II)I", "java.lang.Integer#rotateRight(II)I", "spec.JdkIntRotateKt#rotateSweep(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") "spec.JdkIntRotateKt#rotateSweep(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") "spec.JdkIntRotateKt#rotateSweep(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotateSweep(I)I:0") "spec.JdkIntRotateKt#rotateSweep(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntRotateKt#rotl(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotl(II)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotl(II)I" "spec.JdkIntRotateKt#rotl(II)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_active_leaf "active:spec.JdkIntRotateKt#rotl(II)I:0" ["java.lang.Integer#rotateLeft(II)I", "spec.JdkIntRotateKt#rotl(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0") "spec.JdkIntRotateKt#rotl(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntRotateKt#rotl(II)I") (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntRotateKt#rotl(II)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntRotateKt#rotl(II)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotl(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotl(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntRotateKt#rotl(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0") "spec.JdkIntRotateKt#rotl(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotl(II)I:0") "spec.JdkIntRotateKt#rotl(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntRotateKt#rotl(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntRotateKt#rotr(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#rotr(II)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#rotr(II)I" "spec.JdkIntRotateKt#rotr(II)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_active_leaf "active:spec.JdkIntRotateKt#rotr(II)I:0" ["java.lang.Integer#rotateRight(II)I", "spec.JdkIntRotateKt#rotr(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0") "spec.JdkIntRotateKt#rotr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntRotateKt#rotr(II)I") (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntRotateKt#rotr(II)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntRotateKt#rotr(II)I" (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotr(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntRotateKt#rotr(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntRotateKt#rotr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0") "spec.JdkIntRotateKt#rotr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#rotr(II)I:0") "spec.JdkIntRotateKt#rotr(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntRotateKt#rotr(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I" "spec.JdkIntRotateKt#roundTrip(II)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I" "spec.JdkIntRotateKt#roundTrip(II)I" "java.lang.Integer#rotateRight(II)I"

achates_tv_active_leaf "active:spec.JdkIntRotateKt#roundTrip(II)I:0" ["java.lang.Integer#rotateLeft(II)I", "java.lang.Integer#rotateRight(II)I", "spec.JdkIntRotateKt#roundTrip(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") "spec.JdkIntRotateKt#roundTrip(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I") (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I" (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I" (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") "java.lang.Integer#rotateRight(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") "spec.JdkIntRotateKt#roundTrip(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkIntRotateKt#roundTrip(II)I:0") "spec.JdkIntRotateKt#roundTrip(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntRotateKt.rotateSweep.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkIntRotateKt.rotateSweep.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkIntRotateKt.rotateSweep.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I" _root_.spec.JdkIntRotateKt.rotateBy0

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I" _root_.spec.JdkIntRotateKt.rotateBy1

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I" _root_.spec.JdkIntRotateKt.rotateBy31

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I" _root_.spec.JdkIntRotateKt.rotateBy32

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I" _root_.spec.JdkIntRotateKt.rotateBy33

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I" _root_.spec.JdkIntRotateKt.rotateByMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I" _root_.spec.JdkIntRotateKt.rotateByMin

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I" _root_.spec.JdkIntRotateKt.rotateByMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I" _root_.spec.JdkIntRotateKt.rotateSweep

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntRotateKt#rotl(II)I" _root_.spec.JdkIntRotateKt.rotl

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntRotateKt#rotr(II)I" _root_.spec.JdkIntRotateKt.rotr

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I" _root_.spec.JdkIntRotateKt.roundTrip

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy0(I)I" _root_.spec.JdkIntRotateKt.rotateBy0 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy0(I)I" _root_.spec.JdkIntRotateKt.rotateBy0 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntRotateKt#rotateBy0(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntRotateKt.rotateBy0.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy0(I)I" _root_.spec.JdkIntRotateKt.rotateBy0 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy1(I)I" _root_.spec.JdkIntRotateKt.rotateBy1 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy1(I)I" _root_.spec.JdkIntRotateKt.rotateBy1 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntRotateKt#rotateBy1(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntRotateKt.rotateBy1.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy1(I)I" _root_.spec.JdkIntRotateKt.rotateBy1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy31(I)I" _root_.spec.JdkIntRotateKt.rotateBy31 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy31(I)I" _root_.spec.JdkIntRotateKt.rotateBy31 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntRotateKt#rotateBy31(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntRotateKt.rotateBy31.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy31(I)I" _root_.spec.JdkIntRotateKt.rotateBy31 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy32(I)I" _root_.spec.JdkIntRotateKt.rotateBy32 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy32(I)I" _root_.spec.JdkIntRotateKt.rotateBy32 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntRotateKt#rotateBy32(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntRotateKt.rotateBy32.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy32(I)I" _root_.spec.JdkIntRotateKt.rotateBy32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy33(I)I" _root_.spec.JdkIntRotateKt.rotateBy33 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateBy33(I)I" _root_.spec.JdkIntRotateKt.rotateBy33 _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntRotateKt#rotateBy33(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntRotateKt.rotateBy33.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntRotateKt#rotateBy33(I)I" _root_.spec.JdkIntRotateKt.rotateBy33 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateByMax(I)I" _root_.spec.JdkIntRotateKt.rotateByMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateByMax(I)I" _root_.spec.JdkIntRotateKt.rotateByMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntRotateKt#rotateByMax(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntRotateKt.rotateByMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMax(I)I" _root_.spec.JdkIntRotateKt.rotateByMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateByMin(I)I" _root_.spec.JdkIntRotateKt.rotateByMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateByMin(I)I" _root_.spec.JdkIntRotateKt.rotateByMin _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntRotateKt#rotateByMin(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntRotateKt.rotateByMin.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMin(I)I" _root_.spec.JdkIntRotateKt.rotateByMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateByMinusOne(I)I" _root_.spec.JdkIntRotateKt.rotateByMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateByMinusOne(I)I" _root_.spec.JdkIntRotateKt.rotateByMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntRotateKt#rotateByMinusOne(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntRotateKt.rotateByMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntRotateKt#rotateByMinusOne(I)I" _root_.spec.JdkIntRotateKt.rotateByMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateSweep(I)I" _root_.spec.JdkIntRotateKt.rotateSweep _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotateSweep(I)I" _root_.spec.JdkIntRotateKt.rotateSweep _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntRotateKt#rotateSweep(I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntRotateKt.rotateSweep.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntRotateKt#rotateSweep(I)I" _root_.spec.JdkIntRotateKt.rotateSweep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotl(II)I" _root_.spec.JdkIntRotateKt.rotl _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotl(II)I" _root_.spec.JdkIntRotateKt.rotl _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntRotateKt#rotl(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntRotateKt.rotl.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntRotateKt#rotl(II)I" _root_.spec.JdkIntRotateKt.rotl [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotr(II)I" _root_.spec.JdkIntRotateKt.rotr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#rotr(II)I" _root_.spec.JdkIntRotateKt.rotr _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntRotateKt#rotr(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntRotateKt.rotr.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntRotateKt#rotr(II)I" _root_.spec.JdkIntRotateKt.rotr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#roundTrip(II)I" _root_.spec.JdkIntRotateKt.roundTrip _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkIntRotateKt#roundTrip(II)I" _root_.spec.JdkIntRotateKt.roundTrip _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkIntRotateKt#roundTrip(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkIntRotateKt.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkIntRotateKt#roundTrip(II)I" _root_.spec.JdkIntRotateKt.roundTrip [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
