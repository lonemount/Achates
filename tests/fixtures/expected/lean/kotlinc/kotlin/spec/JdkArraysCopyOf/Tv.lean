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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([BI)[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([CI)[C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([JI)[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([SI)[S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#copyEmpty([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#copyEqual([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#copyMinInt([J)[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#copyNegative([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#growB([BI)[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#growC([CI)[C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#growI([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#growJ([JI)[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#growS([SI)[S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#growThenSet([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#growZ([ZI)[Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#independent([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#lengthOf([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOfKt#rowCopy([[II)[I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#copyEmpty([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#copyEqual([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#copyMinInt([J)[J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#copyNegative([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growB([BI)[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growC([CI)[C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growI([II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growJ([JI)[J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growS([SI)[S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growThenSet([II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growZ([ZI)[Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#independent([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#lengthOf([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#rowCopy([[II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEmpty([I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEmpty([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEmpty([I)[I" "spec.JdkArraysCopyOfKt#copyEmpty([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOfKt#copyEmpty([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0") "spec.JdkArraysCopyOfKt#copyEmpty([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEmpty([I)[I") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEmpty([I)[I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEmpty([I)[I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEmpty([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEmpty([I)[I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEmpty([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0") "spec.JdkArraysCopyOfKt#copyEmpty([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEmpty([I)[I:0") "spec.JdkArraysCopyOfKt#copyEmpty([I)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEmpty([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEqual([I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEqual([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEqual([I)[I" "spec.JdkArraysCopyOfKt#copyEqual([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOfKt#copyEqual([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0") "spec.JdkArraysCopyOfKt#copyEqual([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEqual([I)[I") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEqual([I)[I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEqual([I)[I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEqual([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEqual([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEqual([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0") "spec.JdkArraysCopyOfKt#copyEqual([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyEqual([I)[I:0") "spec.JdkArraysCopyOfKt#copyEqual([I)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEqual([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyMinInt([J)[J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyMinInt([J)[J" "java.util.Arrays#copyOf([JI)[J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyMinInt([J)[J" "spec.JdkArraysCopyOfKt#copyMinInt([J)[J" "java.util.Arrays#copyOf([JI)[J"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0" ["java.util.Arrays#copyOf([JI)[J", "spec.JdkArraysCopyOfKt#copyMinInt([J)[J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([JI)[J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0") "java.util.Arrays#copyOf([JI)[J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0") "spec.JdkArraysCopyOfKt#copyMinInt([J)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyMinInt([J)[J") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyMinInt([J)[J" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyMinInt([J)[J" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyMinInt([J)[J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyMinInt([J)[J"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([JI)[J"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyMinInt([J)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0") "java.util.Arrays#copyOf([JI)[J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0") "spec.JdkArraysCopyOfKt#copyMinInt([J)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyMinInt([J)[J:0") "spec.JdkArraysCopyOfKt#copyMinInt([J)[J"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyMinInt([J)[J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyNegative([I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyNegative([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyNegative([I)[I" "spec.JdkArraysCopyOfKt#copyNegative([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOfKt#copyNegative([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0") "spec.JdkArraysCopyOfKt#copyNegative([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyNegative([I)[I") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyNegative([I)[I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyNegative([I)[I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyNegative([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyNegative([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyNegative([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0") "spec.JdkArraysCopyOfKt#copyNegative([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#copyNegative([I)[I:0") "spec.JdkArraysCopyOfKt#copyNegative([I)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyNegative([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#growB([BI)[B"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#growB([BI)[B" "java.util.Arrays#copyOf([BI)[B"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#growB([BI)[B" "spec.JdkArraysCopyOfKt#growB([BI)[B" "java.util.Arrays#copyOf([BI)[B"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0" ["java.util.Arrays#copyOf([BI)[B", "spec.JdkArraysCopyOfKt#growB([BI)[B"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([BI)[B"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0") "java.util.Arrays#copyOf([BI)[B"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0") "spec.JdkArraysCopyOfKt#growB([BI)[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#growB([BI)[B") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#growB([BI)[B" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#growB([BI)[B" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growB([BI)[B"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growB([BI)[B"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([BI)[B"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#growB([BI)[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0") "java.util.Arrays#copyOf([BI)[B"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0") "spec.JdkArraysCopyOfKt#growB([BI)[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growB([BI)[B:0") "spec.JdkArraysCopyOfKt#growB([BI)[B"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#growB([BI)[B"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#growC([CI)[C"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#growC([CI)[C" "java.util.Arrays#copyOf([CI)[C"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#growC([CI)[C" "spec.JdkArraysCopyOfKt#growC([CI)[C" "java.util.Arrays#copyOf([CI)[C"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0" ["java.util.Arrays#copyOf([CI)[C", "spec.JdkArraysCopyOfKt#growC([CI)[C"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([CI)[C"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0") "java.util.Arrays#copyOf([CI)[C"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0") "spec.JdkArraysCopyOfKt#growC([CI)[C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#growC([CI)[C") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#growC([CI)[C" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#growC([CI)[C" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growC([CI)[C"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growC([CI)[C"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([CI)[C"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#growC([CI)[C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0") "java.util.Arrays#copyOf([CI)[C"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0") "spec.JdkArraysCopyOfKt#growC([CI)[C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growC([CI)[C:0") "spec.JdkArraysCopyOfKt#growC([CI)[C"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#growC([CI)[C"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#growI([II)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#growI([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#growI([II)[I" "spec.JdkArraysCopyOfKt#growI([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#growI([II)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOfKt#growI([II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0") "spec.JdkArraysCopyOfKt#growI([II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#growI([II)[I") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#growI([II)[I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#growI([II)[I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growI([II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growI([II)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#growI([II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0") "spec.JdkArraysCopyOfKt#growI([II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growI([II)[I:0") "spec.JdkArraysCopyOfKt#growI([II)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#growI([II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#growJ([JI)[J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#growJ([JI)[J" "java.util.Arrays#copyOf([JI)[J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#growJ([JI)[J" "spec.JdkArraysCopyOfKt#growJ([JI)[J" "java.util.Arrays#copyOf([JI)[J"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0" ["java.util.Arrays#copyOf([JI)[J", "spec.JdkArraysCopyOfKt#growJ([JI)[J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0") "java.util.Arrays#copyOf([JI)[J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0") "spec.JdkArraysCopyOfKt#growJ([JI)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#growJ([JI)[J") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#growJ([JI)[J" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#growJ([JI)[J" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growJ([JI)[J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growJ([JI)[J"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#growJ([JI)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0") "java.util.Arrays#copyOf([JI)[J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0") "spec.JdkArraysCopyOfKt#growJ([JI)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growJ([JI)[J:0") "spec.JdkArraysCopyOfKt#growJ([JI)[J"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#growJ([JI)[J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#growS([SI)[S"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#growS([SI)[S" "java.util.Arrays#copyOf([SI)[S"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#growS([SI)[S" "spec.JdkArraysCopyOfKt#growS([SI)[S" "java.util.Arrays#copyOf([SI)[S"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0" ["java.util.Arrays#copyOf([SI)[S", "spec.JdkArraysCopyOfKt#growS([SI)[S"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([SI)[S"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0") "java.util.Arrays#copyOf([SI)[S"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0") "spec.JdkArraysCopyOfKt#growS([SI)[S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#growS([SI)[S") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#growS([SI)[S" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#growS([SI)[S" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growS([SI)[S"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growS([SI)[S"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([SI)[S"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#growS([SI)[S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0") "java.util.Arrays#copyOf([SI)[S"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0") "spec.JdkArraysCopyOfKt#growS([SI)[S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growS([SI)[S:0") "spec.JdkArraysCopyOfKt#growS([SI)[S"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#growS([SI)[S"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#growThenSet([II)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#growThenSet([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#growThenSet([II)[I" "spec.JdkArraysCopyOfKt#growThenSet([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOfKt#growThenSet([II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0") "spec.JdkArraysCopyOfKt#growThenSet([II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#growThenSet([II)[I") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#growThenSet([II)[I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#growThenSet([II)[I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growThenSet([II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growThenSet([II)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#growThenSet([II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0") "spec.JdkArraysCopyOfKt#growThenSet([II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growThenSet([II)[I:0") "spec.JdkArraysCopyOfKt#growThenSet([II)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#growThenSet([II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#growZ([ZI)[Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#growZ([ZI)[Z" "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#growZ([ZI)[Z" "spec.JdkArraysCopyOfKt#growZ([ZI)[Z" "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0" ["java.util.Arrays#copyOf([ZI)[Z", "spec.JdkArraysCopyOfKt#growZ([ZI)[Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0") "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0") "spec.JdkArraysCopyOfKt#growZ([ZI)[Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#growZ([ZI)[Z") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#growZ([ZI)[Z" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#growZ([ZI)[Z" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growZ([ZI)[Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#growZ([ZI)[Z"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#growZ([ZI)[Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0") "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0") "spec.JdkArraysCopyOfKt#growZ([ZI)[Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#growZ([ZI)[Z:0") "spec.JdkArraysCopyOfKt#growZ([ZI)[Z"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#growZ([ZI)[Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#independent([II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#independent([II)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#independent([II)I" "spec.JdkArraysCopyOfKt#independent([II)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#independent([II)I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOfKt#independent([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0") "spec.JdkArraysCopyOfKt#independent([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#independent([II)I") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#independent([II)I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#independent([II)I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#independent([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#independent([II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#independent([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0") "spec.JdkArraysCopyOfKt#independent([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#independent([II)I:0") "spec.JdkArraysCopyOfKt#independent([II)I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#independent([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#lengthOf([II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#lengthOf([II)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#lengthOf([II)I" "spec.JdkArraysCopyOfKt#lengthOf([II)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOfKt#lengthOf([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0") "spec.JdkArraysCopyOfKt#lengthOf([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#lengthOf([II)I") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#lengthOf([II)I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#lengthOf([II)I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#lengthOf([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#lengthOf([II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#lengthOf([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0") "spec.JdkArraysCopyOfKt#lengthOf([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#lengthOf([II)I:0") "spec.JdkArraysCopyOfKt#lengthOf([II)I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#lengthOf([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOfKt#rowCopy([[II)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOfKt#rowCopy([[II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOfKt#rowCopy([[II)[I" "spec.JdkArraysCopyOfKt#rowCopy([[II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOfKt#rowCopy([[II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0") "spec.JdkArraysCopyOfKt#rowCopy([[II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOfKt#rowCopy([[II)[I") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOfKt#rowCopy([[II)[I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOfKt#rowCopy([[II)[I" (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#rowCopy([[II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOfKt#rowCopy([[II)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOfKt#rowCopy([[II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0") "spec.JdkArraysCopyOfKt#rowCopy([[II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOfKt#rowCopy([[II)[I:0") "spec.JdkArraysCopyOfKt#rowCopy([[II)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOfKt#rowCopy([[II)[I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEmpty([I)[I" _root_.spec.JdkArraysCopyOfKt.copyEmpty

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEqual([I)[I" _root_.spec.JdkArraysCopyOfKt.copyEqual

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyMinInt([J)[J" _root_.spec.JdkArraysCopyOfKt.copyMinInt

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyNegative([I)[I" _root_.spec.JdkArraysCopyOfKt.copyNegative

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#growB([BI)[B" _root_.spec.JdkArraysCopyOfKt.growB

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#growC([CI)[C" _root_.spec.JdkArraysCopyOfKt.growC

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#growI([II)[I" _root_.spec.JdkArraysCopyOfKt.growI

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#growJ([JI)[J" _root_.spec.JdkArraysCopyOfKt.growJ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#growS([SI)[S" _root_.spec.JdkArraysCopyOfKt.growS

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#growThenSet([II)[I" _root_.spec.JdkArraysCopyOfKt.growThenSet

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#growZ([ZI)[Z" _root_.spec.JdkArraysCopyOfKt.growZ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#independent([II)I" _root_.spec.JdkArraysCopyOfKt.independent

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#lengthOf([II)I" _root_.spec.JdkArraysCopyOfKt.lengthOf

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOfKt#rowCopy([[II)[I" _root_.spec.JdkArraysCopyOfKt.rowCopy

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#copyEmpty([I)[I" _root_.spec.JdkArraysCopyOfKt.copyEmpty _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#copyEmpty([I)[I" _root_.spec.JdkArraysCopyOfKt.copyEmpty _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#copyEmpty([I)[I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.copyEmpty.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEmpty([I)[I" _root_.spec.JdkArraysCopyOfKt.copyEmpty [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#copyEqual([I)[I" _root_.spec.JdkArraysCopyOfKt.copyEqual _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#copyEqual([I)[I" _root_.spec.JdkArraysCopyOfKt.copyEqual _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#copyEqual([I)[I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.copyEqual.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyEqual([I)[I" _root_.spec.JdkArraysCopyOfKt.copyEqual [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#copyMinInt([J)[J" _root_.spec.JdkArraysCopyOfKt.copyMinInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#copyMinInt([J)[J" _root_.spec.JdkArraysCopyOfKt.copyMinInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#copyMinInt([J)[J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.copyMinInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyMinInt([J)[J" _root_.spec.JdkArraysCopyOfKt.copyMinInt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#copyNegative([I)[I" _root_.spec.JdkArraysCopyOfKt.copyNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#copyNegative([I)[I" _root_.spec.JdkArraysCopyOfKt.copyNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#copyNegative([I)[I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.copyNegative.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#copyNegative([I)[I" _root_.spec.JdkArraysCopyOfKt.copyNegative [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growB([BI)[B" _root_.spec.JdkArraysCopyOfKt.growB _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growB([BI)[B" _root_.spec.JdkArraysCopyOfKt.growB _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#growB([BI)[B"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.growB.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#growB([BI)[B" _root_.spec.JdkArraysCopyOfKt.growB [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growC([CI)[C" _root_.spec.JdkArraysCopyOfKt.growC _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growC([CI)[C" _root_.spec.JdkArraysCopyOfKt.growC _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#growC([CI)[C"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.growC.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#growC([CI)[C" _root_.spec.JdkArraysCopyOfKt.growC [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growI([II)[I" _root_.spec.JdkArraysCopyOfKt.growI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growI([II)[I" _root_.spec.JdkArraysCopyOfKt.growI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#growI([II)[I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.growI.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#growI([II)[I" _root_.spec.JdkArraysCopyOfKt.growI [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growJ([JI)[J" _root_.spec.JdkArraysCopyOfKt.growJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growJ([JI)[J" _root_.spec.JdkArraysCopyOfKt.growJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#growJ([JI)[J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.growJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#growJ([JI)[J" _root_.spec.JdkArraysCopyOfKt.growJ [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growS([SI)[S" _root_.spec.JdkArraysCopyOfKt.growS _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growS([SI)[S" _root_.spec.JdkArraysCopyOfKt.growS _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#growS([SI)[S"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.growS.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#growS([SI)[S" _root_.spec.JdkArraysCopyOfKt.growS [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growThenSet([II)[I" _root_.spec.JdkArraysCopyOfKt.growThenSet _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growThenSet([II)[I" _root_.spec.JdkArraysCopyOfKt.growThenSet _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#growThenSet([II)[I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.growThenSet.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#growThenSet([II)[I" _root_.spec.JdkArraysCopyOfKt.growThenSet [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growZ([ZI)[Z" _root_.spec.JdkArraysCopyOfKt.growZ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#growZ([ZI)[Z" _root_.spec.JdkArraysCopyOfKt.growZ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#growZ([ZI)[Z"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.growZ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#growZ([ZI)[Z" _root_.spec.JdkArraysCopyOfKt.growZ [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#independent([II)I" _root_.spec.JdkArraysCopyOfKt.independent _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#independent([II)I" _root_.spec.JdkArraysCopyOfKt.independent _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#independent([II)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.icmple,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.independent.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#independent([II)I" _root_.spec.JdkArraysCopyOfKt.independent [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#lengthOf([II)I" _root_.spec.JdkArraysCopyOfKt.lengthOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#lengthOf([II)I" _root_.spec.JdkArraysCopyOfKt.lengthOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#lengthOf([II)I"
-- tv-kinds: call.jdk,expr.alen,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.lengthOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#lengthOf([II)I" _root_.spec.JdkArraysCopyOfKt.lengthOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#rowCopy([[II)[I" _root_.spec.JdkArraysCopyOfKt.rowCopy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOfKt#rowCopy([[II)[I" _root_.spec.JdkArraysCopyOfKt.rowCopy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOfKt#rowCopy([[II)[I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOfKt.rowCopy.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOfKt#rowCopy([[II)[I" _root_.spec.JdkArraysCopyOfKt.rowCopy [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
