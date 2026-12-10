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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#bitCount(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Integer#rotateLeft(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#abs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#max(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#min(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Arrays#copyOf([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Arrays#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Integer#bitCount(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Integer#rotateLeft(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLookalike#viaJdkAbs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLookalike#viaJdkBits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLookalike#viaJdkCopyOf([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLookalike#viaJdkFill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLookalike#viaJdkMinMax(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLookalike#viaOwnAbs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLookalike#viaOwnBits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLookalike#viaOwnCopyOf([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLookalike#viaOwnFill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkLookalike#viaOwnMinMax(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Math#abs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Math#max(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Math#min(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Arrays#copyOf([II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Arrays#fill([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Integer#bitCount(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Integer#rotateLeft(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkAbs(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkBits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkCopyOf([II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkFill([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkMinMax(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaOwnAbs(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaOwnBits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaOwnCopyOf([II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaOwnFill([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaOwnMinMax(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Math#abs(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Math#max(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Math#min(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.Arrays#copyOf([II)[I:0" ["spec.Arrays#copyOf([II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0") "spec.Arrays#copyOf([II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Arrays#copyOf([II)[I") (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0") (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Arrays#copyOf([II)[I" (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Arrays#copyOf([II)[I" (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.Arrays#copyOf([II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "spec.Arrays#copyOf([II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0") "spec.Arrays#copyOf([II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0") (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arrays#copyOf([II)[I:0") "spec.Arrays#copyOf([II)[I"

achates_tv_words _root_.Ir.doc "spec.Arrays#copyOf([II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.Arrays#fill([II)V"

achates_tv_active_leaf "active:spec.Arrays#fill([II)V:0" ["spec.Arrays#fill([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Arrays#fill([II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Arrays#fill([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Arrays#fill([II)V:0") "spec.Arrays#fill([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Arrays#fill([II)V") (achates_tv_active% "active:spec.Arrays#fill([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arrays#fill([II)V:0") (achates_tv_active% "active:spec.Arrays#fill([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arrays#fill([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Arrays#fill([II)V" (achates_tv_active% "active:spec.Arrays#fill([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Arrays#fill([II)V" (achates_tv_active% "active:spec.Arrays#fill([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.Arrays#fill([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Arrays#fill([II)V"

achates_tv_route_record _root_.Ir.doc "spec.Arrays#fill([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arrays#fill([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arrays#fill([II)V:0") "spec.Arrays#fill([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arrays#fill([II)V:0") (achates_tv_active% "active:spec.Arrays#fill([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arrays#fill([II)V:0") "spec.Arrays#fill([II)V"

achates_tv_words _root_.Ir.doc "spec.Arrays#fill([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.Integer#bitCount(I)I"

achates_tv_active_leaf "active:spec.Integer#bitCount(I)I:0" ["spec.Integer#bitCount(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Integer#bitCount(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Integer#bitCount(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Integer#bitCount(I)I:0") "spec.Integer#bitCount(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Integer#bitCount(I)I") (achates_tv_active% "active:spec.Integer#bitCount(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#bitCount(I)I:0") (achates_tv_active% "active:spec.Integer#bitCount(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#bitCount(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Integer#bitCount(I)I" (achates_tv_active% "active:spec.Integer#bitCount(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Integer#bitCount(I)I" (achates_tv_active% "active:spec.Integer#bitCount(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Integer#bitCount(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Integer#bitCount(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Integer#bitCount(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#bitCount(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#bitCount(I)I:0") "spec.Integer#bitCount(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#bitCount(I)I:0") (achates_tv_active% "active:spec.Integer#bitCount(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#bitCount(I)I:0") "spec.Integer#bitCount(I)I"

achates_tv_words _root_.Ir.doc "spec.Integer#bitCount(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_active_leaf "active:spec.Integer#numberOfLeadingZeros(I)I:0" ["spec.Integer#numberOfLeadingZeros(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0") "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Integer#numberOfLeadingZeros(I)I") (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0") (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Integer#numberOfLeadingZeros(I)I" (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Integer#numberOfLeadingZeros(I)I" (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0") "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0") (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#numberOfLeadingZeros(I)I:0") "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_words _root_.Ir.doc "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Integer#rotateLeft(II)I"

achates_tv_active_leaf "active:spec.Integer#rotateLeft(II)I:0" ["spec.Integer#rotateLeft(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0") "spec.Integer#rotateLeft(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Integer#rotateLeft(II)I") (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0") (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Integer#rotateLeft(II)I" (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Integer#rotateLeft(II)I" (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Integer#rotateLeft(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Integer#rotateLeft(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Integer#rotateLeft(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0") "spec.Integer#rotateLeft(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0") (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Integer#rotateLeft(II)I:0") "spec.Integer#rotateLeft(II)I"

achates_tv_words _root_.Ir.doc "spec.Integer#rotateLeft(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLookalike#viaJdkAbs(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaJdkAbs(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaJdkAbs(I)I" "spec.JdkLookalike#viaJdkAbs(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkLookalike#viaJdkAbs(I)I:0" ["java.lang.Math#abs(I)I", "spec.JdkLookalike#viaJdkAbs(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0") "spec.JdkLookalike#viaJdkAbs(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLookalike#viaJdkAbs(I)I") (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0") (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLookalike#viaJdkAbs(I)I" (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLookalike#viaJdkAbs(I)I" (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLookalike#viaJdkAbs(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLookalike#viaJdkAbs(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLookalike#viaJdkAbs(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0") "spec.JdkLookalike#viaJdkAbs(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0") (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkAbs(I)I:0") "spec.JdkLookalike#viaJdkAbs(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkLookalike#viaJdkAbs(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I" "spec.JdkLookalike#viaJdkBits(I)I" "java.lang.Integer#bitCount(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I" "spec.JdkLookalike#viaJdkBits(I)I" "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I" "spec.JdkLookalike#viaJdkBits(I)I" "java.lang.Integer#rotateLeft(II)I"

achates_tv_active_leaf "active:spec.JdkLookalike#viaJdkBits(I)I:0" ["java.lang.Integer#bitCount(I)I", "java.lang.Integer#numberOfLeadingZeros(I)I", "java.lang.Integer#rotateLeft(II)I", "spec.JdkLookalike#viaJdkBits(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") "spec.JdkLookalike#viaJdkBits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I") (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I" (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I" (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#bitCount(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Integer#rotateLeft(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") "java.lang.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") "java.lang.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") "java.lang.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") "spec.JdkLookalike#viaJdkBits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkBits(I)I:0") "spec.JdkLookalike#viaJdkBits(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLookalike#viaJdkCopyOf([II)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaJdkCopyOf([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaJdkCopyOf([II)[I" "spec.JdkLookalike#viaJdkCopyOf([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkLookalike#viaJdkCopyOf([II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0") "spec.JdkLookalike#viaJdkCopyOf([II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLookalike#viaJdkCopyOf([II)[I") (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0") (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLookalike#viaJdkCopyOf([II)[I" (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLookalike#viaJdkCopyOf([II)[I" (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLookalike#viaJdkCopyOf([II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLookalike#viaJdkCopyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLookalike#viaJdkCopyOf([II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0") "spec.JdkLookalike#viaJdkCopyOf([II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0") (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkCopyOf([II)[I:0") "spec.JdkLookalike#viaJdkCopyOf([II)[I"

achates_tv_words _root_.Ir.doc "spec.JdkLookalike#viaJdkCopyOf([II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLookalike#viaJdkFill([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaJdkFill([II)V" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaJdkFill([II)V" "spec.JdkLookalike#viaJdkFill([II)V" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:spec.JdkLookalike#viaJdkFill([II)V:0" ["java.util.Arrays#fill([II)V", "spec.JdkLookalike#viaJdkFill([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0") "spec.JdkLookalike#viaJdkFill([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLookalike#viaJdkFill([II)V") (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0") (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLookalike#viaJdkFill([II)V" (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLookalike#viaJdkFill([II)V" (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLookalike#viaJdkFill([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLookalike#viaJdkFill([II)V"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#fill([II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkLookalike#viaJdkFill([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0") "spec.JdkLookalike#viaJdkFill([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0") (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkFill([II)V:0") "spec.JdkLookalike#viaJdkFill([II)V"

achates_tv_words _root_.Ir.doc "spec.JdkLookalike#viaJdkFill([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I" "spec.JdkLookalike#viaJdkMinMax(II)I" "java.lang.Math#max(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I" "spec.JdkLookalike#viaJdkMinMax(II)I" "java.lang.Math#min(II)I"

achates_tv_active_leaf "active:spec.JdkLookalike#viaJdkMinMax(II)I:0" ["java.lang.Math#max(II)I", "java.lang.Math#min(II)I", "spec.JdkLookalike#viaJdkMinMax(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") "spec.JdkLookalike#viaJdkMinMax(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I") (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I" (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I" (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#max(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#min(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") "spec.JdkLookalike#viaJdkMinMax(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaJdkMinMax(II)I:0") "spec.JdkLookalike#viaJdkMinMax(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLookalike#viaOwnAbs(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaOwnAbs(I)I" "spec.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaOwnAbs(I)I" "spec.JdkLookalike#viaOwnAbs(I)I" "spec.Math#abs(I)I"

achates_tv_active_leaf "active:spec.JdkLookalike#viaOwnAbs(I)I:0" ["spec.JdkLookalike#viaOwnAbs(I)I", "spec.Math#abs(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0") "spec.JdkLookalike#viaOwnAbs(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0") "spec.Math#abs(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLookalike#viaOwnAbs(I)I") (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Math#abs(I)I") (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0") (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLookalike#viaOwnAbs(I)I" (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLookalike#viaOwnAbs(I)I" (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLookalike#viaOwnAbs(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLookalike#viaOwnAbs(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLookalike#viaOwnAbs(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Math#abs(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0") "spec.JdkLookalike#viaOwnAbs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0") "spec.Math#abs(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0") (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnAbs(I)I:0") "spec.JdkLookalike#viaOwnAbs(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkLookalike#viaOwnAbs(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I" "spec.Integer#bitCount(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I" "spec.JdkLookalike#viaOwnBits(I)I" "spec.Integer#bitCount(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I" "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I" "spec.JdkLookalike#viaOwnBits(I)I" "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I" "spec.Integer#rotateLeft(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I" "spec.JdkLookalike#viaOwnBits(I)I" "spec.Integer#rotateLeft(II)I"

achates_tv_active_leaf "active:spec.JdkLookalike#viaOwnBits(I)I:0" ["spec.Integer#bitCount(I)I", "spec.Integer#numberOfLeadingZeros(I)I", "spec.Integer#rotateLeft(II)I", "spec.JdkLookalike#viaOwnBits(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") "spec.Integer#bitCount(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") "spec.Integer#rotateLeft(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") "spec.JdkLookalike#viaOwnBits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Integer#bitCount(I)I") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Integer#numberOfLeadingZeros(I)I") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Integer#rotateLeft(II)I") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I" (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I" (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") "spec.Integer#bitCount(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") "spec.Integer#numberOfLeadingZeros(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") "spec.Integer#rotateLeft(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") "spec.JdkLookalike#viaOwnBits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnBits(I)I:0") "spec.JdkLookalike#viaOwnBits(I)I"

achates_tv_words _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLookalike#viaOwnCopyOf([II)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaOwnCopyOf([II)[I" "spec.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaOwnCopyOf([II)[I" "spec.JdkLookalike#viaOwnCopyOf([II)[I" "spec.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0" ["spec.Arrays#copyOf([II)[I", "spec.JdkLookalike#viaOwnCopyOf([II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0") "spec.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0") "spec.JdkLookalike#viaOwnCopyOf([II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Arrays#copyOf([II)[I") (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLookalike#viaOwnCopyOf([II)[I") (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0") (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLookalike#viaOwnCopyOf([II)[I" (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLookalike#viaOwnCopyOf([II)[I" (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLookalike#viaOwnCopyOf([II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLookalike#viaOwnCopyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLookalike#viaOwnCopyOf([II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0") "spec.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0") "spec.JdkLookalike#viaOwnCopyOf([II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0") (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnCopyOf([II)[I:0") "spec.JdkLookalike#viaOwnCopyOf([II)[I"

achates_tv_words _root_.Ir.doc "spec.JdkLookalike#viaOwnCopyOf([II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLookalike#viaOwnFill([II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaOwnFill([II)V" "spec.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaOwnFill([II)V" "spec.JdkLookalike#viaOwnFill([II)V" "spec.Arrays#fill([II)V"

achates_tv_active_leaf "active:spec.JdkLookalike#viaOwnFill([II)V:0" ["spec.Arrays#fill([II)V", "spec.JdkLookalike#viaOwnFill([II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0") "spec.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0") "spec.JdkLookalike#viaOwnFill([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Arrays#fill([II)V") (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLookalike#viaOwnFill([II)V") (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0") (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLookalike#viaOwnFill([II)V" (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLookalike#viaOwnFill([II)V" (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLookalike#viaOwnFill([II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLookalike#viaOwnFill([II)V"

achates_tv_route_record _root_.Ir.doc "spec.JdkLookalike#viaOwnFill([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0") "spec.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0") "spec.JdkLookalike#viaOwnFill([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0") (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnFill([II)V:0") "spec.JdkLookalike#viaOwnFill([II)V"

achates_tv_words _root_.Ir.doc "spec.JdkLookalike#viaOwnFill([II)V"

achates_tv_activation_root _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I" "spec.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I" "spec.JdkLookalike#viaOwnMinMax(II)I" "spec.Math#max(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I" "spec.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I" "spec.JdkLookalike#viaOwnMinMax(II)I" "spec.Math#min(II)I"

achates_tv_active_leaf "active:spec.JdkLookalike#viaOwnMinMax(II)I:0" ["spec.JdkLookalike#viaOwnMinMax(II)I", "spec.Math#max(II)I", "spec.Math#min(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") "spec.JdkLookalike#viaOwnMinMax(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") "spec.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") "spec.Math#min(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Math#max(II)I") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Math#min(II)I") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I" (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I" (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Math#max(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Math#min(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") "spec.JdkLookalike#viaOwnMinMax(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") "spec.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") "spec.Math#min(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkLookalike#viaOwnMinMax(II)I:0") "spec.JdkLookalike#viaOwnMinMax(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Math#abs(I)I"

achates_tv_active_leaf "active:spec.Math#abs(I)I:0" ["spec.Math#abs(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Math#abs(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Math#abs(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Math#abs(I)I:0") "spec.Math#abs(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Math#abs(I)I") (achates_tv_active% "active:spec.Math#abs(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#abs(I)I:0") (achates_tv_active% "active:spec.Math#abs(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#abs(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Math#abs(I)I" (achates_tv_active% "active:spec.Math#abs(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Math#abs(I)I" (achates_tv_active% "active:spec.Math#abs(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Math#abs(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Math#abs(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#abs(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#abs(I)I:0") "spec.Math#abs(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#abs(I)I:0") (achates_tv_active% "active:spec.Math#abs(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#abs(I)I:0") "spec.Math#abs(I)I"

achates_tv_words _root_.Ir.doc "spec.Math#abs(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Math#max(II)I"

achates_tv_active_leaf "active:spec.Math#max(II)I:0" ["spec.Math#max(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Math#max(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Math#max(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Math#max(II)I:0") "spec.Math#max(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Math#max(II)I") (achates_tv_active% "active:spec.Math#max(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#max(II)I:0") (achates_tv_active% "active:spec.Math#max(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#max(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Math#max(II)I" (achates_tv_active% "active:spec.Math#max(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Math#max(II)I" (achates_tv_active% "active:spec.Math#max(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Math#max(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Math#max(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#max(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#max(II)I:0") "spec.Math#max(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#max(II)I:0") (achates_tv_active% "active:spec.Math#max(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#max(II)I:0") "spec.Math#max(II)I"

achates_tv_words _root_.Ir.doc "spec.Math#max(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Math#min(II)I"

achates_tv_active_leaf "active:spec.Math#min(II)I:0" ["spec.Math#min(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Math#min(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Math#min(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Math#min(II)I:0") "spec.Math#min(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Math#min(II)I") (achates_tv_active% "active:spec.Math#min(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#min(II)I:0") (achates_tv_active% "active:spec.Math#min(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#min(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Math#min(II)I" (achates_tv_active% "active:spec.Math#min(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Math#min(II)I" (achates_tv_active% "active:spec.Math#min(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Math#min(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Math#min(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#min(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#min(II)I:0") "spec.Math#min(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#min(II)I:0") (achates_tv_active% "active:spec.Math#min(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Math#min(II)I:0") "spec.Math#min(II)I"

achates_tv_words _root_.Ir.doc "spec.Math#min(II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.Arrays.copyOf.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.Arrays.copyOf.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.Arrays.copyOf.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.Arrays.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.Arrays.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.Arrays.fill.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Arrays#copyOf([II)[I" _root_.spec.Arrays.copyOf

achates_tv_scalar_entry _root_.Ir.doc "spec.Arrays#fill([II)V" _root_.spec.Arrays.fill

achates_tv_scalar_entry _root_.Ir.doc "spec.Integer#bitCount(I)I" _root_.spec.Integer.bitCount

achates_tv_scalar_entry _root_.Ir.doc "spec.Integer#numberOfLeadingZeros(I)I" _root_.spec.Integer.numberOfLeadingZeros

achates_tv_scalar_entry _root_.Ir.doc "spec.Integer#rotateLeft(II)I" _root_.spec.Integer.rotateLeft

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLookalike#viaJdkAbs(I)I" _root_.spec.JdkLookalike.viaJdkAbs

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I" _root_.spec.JdkLookalike.viaJdkBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLookalike#viaJdkCopyOf([II)[I" _root_.spec.JdkLookalike.viaJdkCopyOf

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLookalike#viaJdkFill([II)V" _root_.spec.JdkLookalike.viaJdkFill

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I" _root_.spec.JdkLookalike.viaJdkMinMax

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLookalike#viaOwnAbs(I)I" _root_.spec.JdkLookalike.viaOwnAbs

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I" _root_.spec.JdkLookalike.viaOwnBits

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLookalike#viaOwnCopyOf([II)[I" _root_.spec.JdkLookalike.viaOwnCopyOf

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLookalike#viaOwnFill([II)V" _root_.spec.JdkLookalike.viaOwnFill

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I" _root_.spec.JdkLookalike.viaOwnMinMax

achates_tv_scalar_entry _root_.Ir.doc "spec.Math#abs(I)I" _root_.spec.Math.abs

achates_tv_scalar_entry _root_.Ir.doc "spec.Math#max(II)I" _root_.spec.Math.max

achates_tv_scalar_entry _root_.Ir.doc "spec.Math#min(II)I" _root_.spec.Math.min

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Arrays#copyOf([II)[I" _root_.spec.Arrays.copyOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Arrays#copyOf([II)[I" _root_.spec.Arrays.copyOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Arrays#copyOf([II)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.Arrays.copyOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.Arrays#copyOf([II)[I" _root_.spec.Arrays.copyOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Arrays#fill([II)V" _root_.spec.Arrays.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Arrays#fill([II)V" _root_.spec.Arrays.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Arrays#fill([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.Arrays.fill.tv : _root_.Sem.tv _root_.Ir.doc "spec.Arrays#fill([II)V" _root_.spec.Arrays.fill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Integer#bitCount(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Integer.bitCount.tv : _root_.Sem.tv _root_.Ir.doc "spec.Integer#bitCount(I)I" _root_.spec.Integer.bitCount [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Integer#numberOfLeadingZeros(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Integer.numberOfLeadingZeros.tv : _root_.Sem.tv _root_.Ir.doc "spec.Integer#numberOfLeadingZeros(I)I" _root_.spec.Integer.numberOfLeadingZeros [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Integer#rotateLeft(II)I"
-- tv-kinds: expr.binop,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Integer.rotateLeft.tv : _root_.Sem.tv _root_.Ir.doc "spec.Integer#rotateLeft(II)I" _root_.spec.Integer.rotateLeft [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkAbs(I)I" _root_.spec.JdkLookalike.viaJdkAbs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkAbs(I)I" _root_.spec.JdkLookalike.viaJdkAbs _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLookalike#viaJdkAbs(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkLookalike.viaJdkAbs.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLookalike#viaJdkAbs(I)I" _root_.spec.JdkLookalike.viaJdkAbs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkBits(I)I" _root_.spec.JdkLookalike.viaJdkBits _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkBits(I)I" _root_.spec.JdkLookalike.viaJdkBits _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLookalike#viaJdkBits(I)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkLookalike.viaJdkBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLookalike#viaJdkBits(I)I" _root_.spec.JdkLookalike.viaJdkBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkCopyOf([II)[I" _root_.spec.JdkLookalike.viaJdkCopyOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkCopyOf([II)[I" _root_.spec.JdkLookalike.viaJdkCopyOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLookalike#viaJdkCopyOf([II)[I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkLookalike.viaJdkCopyOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLookalike#viaJdkCopyOf([II)[I" _root_.spec.JdkLookalike.viaJdkCopyOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkFill([II)V" _root_.spec.JdkLookalike.viaJdkFill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkFill([II)V" _root_.spec.JdkLookalike.viaJdkFill _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLookalike#viaJdkFill([II)V"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkLookalike.viaJdkFill.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLookalike#viaJdkFill([II)V" _root_.spec.JdkLookalike.viaJdkFill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkMinMax(II)I" _root_.spec.JdkLookalike.viaJdkMinMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaJdkMinMax(II)I" _root_.spec.JdkLookalike.viaJdkMinMax _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLookalike#viaJdkMinMax(II)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkLookalike.viaJdkMinMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLookalike#viaJdkMinMax(II)I" _root_.spec.JdkLookalike.viaJdkMinMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Math#abs(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.unop,op.icmpge,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.Math.abs.tv : _root_.Sem.tv _root_.Ir.doc "spec.Math#abs(I)I" _root_.spec.Math.abs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.JdkLookalike#viaOwnAbs(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkLookalike.viaOwnAbs.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLookalike#viaOwnAbs(I)I" _root_.spec.JdkLookalike.viaOwnAbs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.JdkLookalike#viaOwnBits(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkLookalike.viaOwnBits.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLookalike#viaOwnBits(I)I" _root_.spec.JdkLookalike.viaOwnBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaOwnCopyOf([II)[I" _root_.spec.JdkLookalike.viaOwnCopyOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaOwnCopyOf([II)[I" _root_.spec.JdkLookalike.viaOwnCopyOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLookalike#viaOwnCopyOf([II)[I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkLookalike.viaOwnCopyOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLookalike#viaOwnCopyOf([II)[I" _root_.spec.JdkLookalike.viaOwnCopyOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaOwnFill([II)V" _root_.spec.JdkLookalike.viaOwnFill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkLookalike#viaOwnFill([II)V" _root_.spec.JdkLookalike.viaOwnFill _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkLookalike#viaOwnFill([II)V"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.JdkLookalike.viaOwnFill.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLookalike#viaOwnFill([II)V" _root_.spec.JdkLookalike.viaOwnFill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Math#min(II)I"
-- tv-kinds: cond.cmp,expr.load,op.icmpge,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.Math.min.tv : _root_.Sem.tv _root_.Ir.doc "spec.Math#min(II)I" _root_.spec.Math.min [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Math#max(II)I"
-- tv-kinds: cond.cmp,expr.load,op.icmpge,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.Math.max.tv : _root_.Sem.tv _root_.Ir.doc "spec.Math#max(II)I" _root_.spec.Math.max [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.JdkLookalike#viaOwnMinMax(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkLookalike.viaOwnMinMax.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkLookalike#viaOwnMinMax(II)I" _root_.spec.JdkLookalike.viaOwnMinMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
