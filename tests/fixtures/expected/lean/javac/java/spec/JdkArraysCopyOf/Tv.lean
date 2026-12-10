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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#copyEmpty([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#copyEqual([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#copyMinInt([J)[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#copyNegative([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#growB([BI)[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#growC([CI)[C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#growI([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#growJ([JI)[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#growS([SI)[S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#growThenSet([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#growZ([ZI)[Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#independent([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#lengthOf([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkArraysCopyOf#rowCopy([[II)[I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#copyEmpty([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#copyEqual([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#copyMinInt([J)[J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#copyNegative([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growB([BI)[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growC([CI)[C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growI([II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growJ([JI)[J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growS([SI)[S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growThenSet([II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growZ([ZI)[Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#independent([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#lengthOf([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#rowCopy([[II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#copyEmpty([I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#copyEmpty([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#copyEmpty([I)[I" "spec.JdkArraysCopyOf#copyEmpty([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOf#copyEmpty([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0") "spec.JdkArraysCopyOf#copyEmpty([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#copyEmpty([I)[I") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#copyEmpty([I)[I" (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#copyEmpty([I)[I" (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#copyEmpty([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#copyEmpty([I)[I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#copyEmpty([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0") "spec.JdkArraysCopyOf#copyEmpty([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEmpty([I)[I:0") "spec.JdkArraysCopyOf#copyEmpty([I)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#copyEmpty([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#copyEqual([I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#copyEqual([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#copyEqual([I)[I" "spec.JdkArraysCopyOf#copyEqual([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOf#copyEqual([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0") "spec.JdkArraysCopyOf#copyEqual([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#copyEqual([I)[I") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#copyEqual([I)[I" (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#copyEqual([I)[I" (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#copyEqual([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#copyEqual([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#copyEqual([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0") "spec.JdkArraysCopyOf#copyEqual([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyEqual([I)[I:0") "spec.JdkArraysCopyOf#copyEqual([I)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#copyEqual([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#copyMinInt([J)[J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#copyMinInt([J)[J" "java.util.Arrays#copyOf([JI)[J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#copyMinInt([J)[J" "spec.JdkArraysCopyOf#copyMinInt([J)[J" "java.util.Arrays#copyOf([JI)[J"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0" ["java.util.Arrays#copyOf([JI)[J", "spec.JdkArraysCopyOf#copyMinInt([J)[J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([JI)[J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0") "java.util.Arrays#copyOf([JI)[J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0") "spec.JdkArraysCopyOf#copyMinInt([J)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#copyMinInt([J)[J") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#copyMinInt([J)[J" (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#copyMinInt([J)[J" (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#copyMinInt([J)[J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#copyMinInt([J)[J"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([JI)[J"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#copyMinInt([J)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0") "java.util.Arrays#copyOf([JI)[J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0") "spec.JdkArraysCopyOf#copyMinInt([J)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyMinInt([J)[J:0") "spec.JdkArraysCopyOf#copyMinInt([J)[J"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#copyMinInt([J)[J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#copyNegative([I)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#copyNegative([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#copyNegative([I)[I" "spec.JdkArraysCopyOf#copyNegative([I)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOf#copyNegative([I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0") "spec.JdkArraysCopyOf#copyNegative([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#copyNegative([I)[I") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#copyNegative([I)[I" (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#copyNegative([I)[I" (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#copyNegative([I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#copyNegative([I)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#copyNegative([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0") "spec.JdkArraysCopyOf#copyNegative([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#copyNegative([I)[I:0") "spec.JdkArraysCopyOf#copyNegative([I)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#copyNegative([I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#growB([BI)[B"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#growB([BI)[B" "java.util.Arrays#copyOf([BI)[B"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#growB([BI)[B" "spec.JdkArraysCopyOf#growB([BI)[B" "java.util.Arrays#copyOf([BI)[B"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#growB([BI)[B:0" ["java.util.Arrays#copyOf([BI)[B", "spec.JdkArraysCopyOf#growB([BI)[B"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([BI)[B"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0") "java.util.Arrays#copyOf([BI)[B"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0") "spec.JdkArraysCopyOf#growB([BI)[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#growB([BI)[B") (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#growB([BI)[B" (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#growB([BI)[B" (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growB([BI)[B"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growB([BI)[B"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([BI)[B"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#growB([BI)[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0") "java.util.Arrays#copyOf([BI)[B"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0") "spec.JdkArraysCopyOf#growB([BI)[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growB([BI)[B:0") "spec.JdkArraysCopyOf#growB([BI)[B"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#growB([BI)[B"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#growC([CI)[C"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#growC([CI)[C" "java.util.Arrays#copyOf([CI)[C"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#growC([CI)[C" "spec.JdkArraysCopyOf#growC([CI)[C" "java.util.Arrays#copyOf([CI)[C"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#growC([CI)[C:0" ["java.util.Arrays#copyOf([CI)[C", "spec.JdkArraysCopyOf#growC([CI)[C"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([CI)[C"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0") "java.util.Arrays#copyOf([CI)[C"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0") "spec.JdkArraysCopyOf#growC([CI)[C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#growC([CI)[C") (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#growC([CI)[C" (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#growC([CI)[C" (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growC([CI)[C"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growC([CI)[C"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([CI)[C"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#growC([CI)[C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0") "java.util.Arrays#copyOf([CI)[C"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0") "spec.JdkArraysCopyOf#growC([CI)[C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growC([CI)[C:0") "spec.JdkArraysCopyOf#growC([CI)[C"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#growC([CI)[C"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#growI([II)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#growI([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#growI([II)[I" "spec.JdkArraysCopyOf#growI([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#growI([II)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOf#growI([II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0") "spec.JdkArraysCopyOf#growI([II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#growI([II)[I") (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#growI([II)[I" (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#growI([II)[I" (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growI([II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growI([II)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#growI([II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0") "spec.JdkArraysCopyOf#growI([II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growI([II)[I:0") "spec.JdkArraysCopyOf#growI([II)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#growI([II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#growJ([JI)[J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#growJ([JI)[J" "java.util.Arrays#copyOf([JI)[J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#growJ([JI)[J" "spec.JdkArraysCopyOf#growJ([JI)[J" "java.util.Arrays#copyOf([JI)[J"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#growJ([JI)[J:0" ["java.util.Arrays#copyOf([JI)[J", "spec.JdkArraysCopyOf#growJ([JI)[J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0") "java.util.Arrays#copyOf([JI)[J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0") "spec.JdkArraysCopyOf#growJ([JI)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#growJ([JI)[J") (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#growJ([JI)[J" (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#growJ([JI)[J" (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growJ([JI)[J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growJ([JI)[J"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#growJ([JI)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0") "java.util.Arrays#copyOf([JI)[J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0") "spec.JdkArraysCopyOf#growJ([JI)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growJ([JI)[J:0") "spec.JdkArraysCopyOf#growJ([JI)[J"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#growJ([JI)[J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#growS([SI)[S"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#growS([SI)[S" "java.util.Arrays#copyOf([SI)[S"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#growS([SI)[S" "spec.JdkArraysCopyOf#growS([SI)[S" "java.util.Arrays#copyOf([SI)[S"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#growS([SI)[S:0" ["java.util.Arrays#copyOf([SI)[S", "spec.JdkArraysCopyOf#growS([SI)[S"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([SI)[S"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0") "java.util.Arrays#copyOf([SI)[S"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0") "spec.JdkArraysCopyOf#growS([SI)[S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#growS([SI)[S") (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#growS([SI)[S" (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#growS([SI)[S" (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growS([SI)[S"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growS([SI)[S"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([SI)[S"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#growS([SI)[S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0") "java.util.Arrays#copyOf([SI)[S"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0") "spec.JdkArraysCopyOf#growS([SI)[S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growS([SI)[S:0") "spec.JdkArraysCopyOf#growS([SI)[S"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#growS([SI)[S"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#growThenSet([II)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#growThenSet([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#growThenSet([II)[I" "spec.JdkArraysCopyOf#growThenSet([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOf#growThenSet([II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0") "spec.JdkArraysCopyOf#growThenSet([II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#growThenSet([II)[I") (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#growThenSet([II)[I" (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#growThenSet([II)[I" (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growThenSet([II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growThenSet([II)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#growThenSet([II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0") "spec.JdkArraysCopyOf#growThenSet([II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growThenSet([II)[I:0") "spec.JdkArraysCopyOf#growThenSet([II)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#growThenSet([II)[I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#growZ([ZI)[Z"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#growZ([ZI)[Z" "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#growZ([ZI)[Z" "spec.JdkArraysCopyOf#growZ([ZI)[Z" "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0" ["java.util.Arrays#copyOf([ZI)[Z", "spec.JdkArraysCopyOf#growZ([ZI)[Z"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0") "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0") "spec.JdkArraysCopyOf#growZ([ZI)[Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#growZ([ZI)[Z") (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#growZ([ZI)[Z" (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#growZ([ZI)[Z" (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growZ([ZI)[Z"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#growZ([ZI)[Z"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#growZ([ZI)[Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0") "java.util.Arrays#copyOf([ZI)[Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0") "spec.JdkArraysCopyOf#growZ([ZI)[Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#growZ([ZI)[Z:0") "spec.JdkArraysCopyOf#growZ([ZI)[Z"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#growZ([ZI)[Z"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#independent([II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#independent([II)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#independent([II)I" "spec.JdkArraysCopyOf#independent([II)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#independent([II)I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOf#independent([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0") "spec.JdkArraysCopyOf#independent([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#independent([II)I") (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#independent([II)I" (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#independent([II)I" (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#independent([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#independent([II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#independent([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0") "spec.JdkArraysCopyOf#independent([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#independent([II)I:0") "spec.JdkArraysCopyOf#independent([II)I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#independent([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#lengthOf([II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#lengthOf([II)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#lengthOf([II)I" "spec.JdkArraysCopyOf#lengthOf([II)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#lengthOf([II)I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOf#lengthOf([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0") "spec.JdkArraysCopyOf#lengthOf([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#lengthOf([II)I") (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#lengthOf([II)I" (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#lengthOf([II)I" (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#lengthOf([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#lengthOf([II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#lengthOf([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0") "spec.JdkArraysCopyOf#lengthOf([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#lengthOf([II)I:0") "spec.JdkArraysCopyOf#lengthOf([II)I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#lengthOf([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkArraysCopyOf#rowCopy([[II)[I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkArraysCopyOf#rowCopy([[II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkArraysCopyOf#rowCopy([[II)[I" "spec.JdkArraysCopyOf#rowCopy([[II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0" ["java.util.Arrays#copyOf([II)[I", "spec.JdkArraysCopyOf#rowCopy([[II)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0") "spec.JdkArraysCopyOf#rowCopy([[II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkArraysCopyOf#rowCopy([[II)[I") (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkArraysCopyOf#rowCopy([[II)[I" (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkArraysCopyOf#rowCopy([[II)[I" (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkArraysCopyOf#rowCopy([[II)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkArraysCopyOf#rowCopy([[II)[I"

achates_tv_route_record _root_.Ir.doc "spec.JdkArraysCopyOf#rowCopy([[II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0") "spec.JdkArraysCopyOf#rowCopy([[II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0") (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkArraysCopyOf#rowCopy([[II)[I:0") "spec.JdkArraysCopyOf#rowCopy([[II)[I"

achates_tv_words _root_.Ir.doc "spec.JdkArraysCopyOf#rowCopy([[II)[I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#copyEmpty([I)[I" _root_.spec.JdkArraysCopyOf.copyEmpty

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#copyEqual([I)[I" _root_.spec.JdkArraysCopyOf.copyEqual

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#copyMinInt([J)[J" _root_.spec.JdkArraysCopyOf.copyMinInt

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#copyNegative([I)[I" _root_.spec.JdkArraysCopyOf.copyNegative

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#growB([BI)[B" _root_.spec.JdkArraysCopyOf.growB

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#growC([CI)[C" _root_.spec.JdkArraysCopyOf.growC

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#growI([II)[I" _root_.spec.JdkArraysCopyOf.growI

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#growJ([JI)[J" _root_.spec.JdkArraysCopyOf.growJ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#growS([SI)[S" _root_.spec.JdkArraysCopyOf.growS

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#growThenSet([II)[I" _root_.spec.JdkArraysCopyOf.growThenSet

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#growZ([ZI)[Z" _root_.spec.JdkArraysCopyOf.growZ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#independent([II)I" _root_.spec.JdkArraysCopyOf.independent

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#lengthOf([II)I" _root_.spec.JdkArraysCopyOf.lengthOf

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkArraysCopyOf#rowCopy([[II)[I" _root_.spec.JdkArraysCopyOf.rowCopy

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#copyEmpty([I)[I" _root_.spec.JdkArraysCopyOf.copyEmpty _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#copyEmpty([I)[I" _root_.spec.JdkArraysCopyOf.copyEmpty _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#copyEmpty([I)[I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.copyEmpty.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#copyEmpty([I)[I" _root_.spec.JdkArraysCopyOf.copyEmpty [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#copyEqual([I)[I" _root_.spec.JdkArraysCopyOf.copyEqual _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#copyEqual([I)[I" _root_.spec.JdkArraysCopyOf.copyEqual _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#copyEqual([I)[I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.copyEqual.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#copyEqual([I)[I" _root_.spec.JdkArraysCopyOf.copyEqual [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#copyMinInt([J)[J" _root_.spec.JdkArraysCopyOf.copyMinInt _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#copyMinInt([J)[J" _root_.spec.JdkArraysCopyOf.copyMinInt _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#copyMinInt([J)[J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.copyMinInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#copyMinInt([J)[J" _root_.spec.JdkArraysCopyOf.copyMinInt [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#copyNegative([I)[I" _root_.spec.JdkArraysCopyOf.copyNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#copyNegative([I)[I" _root_.spec.JdkArraysCopyOf.copyNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#copyNegative([I)[I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.copyNegative.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#copyNegative([I)[I" _root_.spec.JdkArraysCopyOf.copyNegative [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growB([BI)[B" _root_.spec.JdkArraysCopyOf.growB _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growB([BI)[B" _root_.spec.JdkArraysCopyOf.growB _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#growB([BI)[B"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.growB.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#growB([BI)[B" _root_.spec.JdkArraysCopyOf.growB [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growC([CI)[C" _root_.spec.JdkArraysCopyOf.growC _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growC([CI)[C" _root_.spec.JdkArraysCopyOf.growC _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#growC([CI)[C"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.growC.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#growC([CI)[C" _root_.spec.JdkArraysCopyOf.growC [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growI([II)[I" _root_.spec.JdkArraysCopyOf.growI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growI([II)[I" _root_.spec.JdkArraysCopyOf.growI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#growI([II)[I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.growI.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#growI([II)[I" _root_.spec.JdkArraysCopyOf.growI [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growJ([JI)[J" _root_.spec.JdkArraysCopyOf.growJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growJ([JI)[J" _root_.spec.JdkArraysCopyOf.growJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#growJ([JI)[J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.growJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#growJ([JI)[J" _root_.spec.JdkArraysCopyOf.growJ [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growS([SI)[S" _root_.spec.JdkArraysCopyOf.growS _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growS([SI)[S" _root_.spec.JdkArraysCopyOf.growS _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#growS([SI)[S"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.growS.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#growS([SI)[S" _root_.spec.JdkArraysCopyOf.growS [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growThenSet([II)[I" _root_.spec.JdkArraysCopyOf.growThenSet _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growThenSet([II)[I" _root_.spec.JdkArraysCopyOf.growThenSet _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#growThenSet([II)[I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.growThenSet.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#growThenSet([II)[I" _root_.spec.JdkArraysCopyOf.growThenSet [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growZ([ZI)[Z" _root_.spec.JdkArraysCopyOf.growZ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#growZ([ZI)[Z" _root_.spec.JdkArraysCopyOf.growZ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#growZ([ZI)[Z"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.growZ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#growZ([ZI)[Z" _root_.spec.JdkArraysCopyOf.growZ [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#independent([II)I" _root_.spec.JdkArraysCopyOf.independent _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#independent([II)I" _root_.spec.JdkArraysCopyOf.independent _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#independent([II)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.icmple,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.independent.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#independent([II)I" _root_.spec.JdkArraysCopyOf.independent [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#lengthOf([II)I" _root_.spec.JdkArraysCopyOf.lengthOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#lengthOf([II)I" _root_.spec.JdkArraysCopyOf.lengthOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#lengthOf([II)I"
-- tv-kinds: call.jdk,expr.alen,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.lengthOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#lengthOf([II)I" _root_.spec.JdkArraysCopyOf.lengthOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#rowCopy([[II)[I" _root_.spec.JdkArraysCopyOf.rowCopy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkArraysCopyOf#rowCopy([[II)[I" _root_.spec.JdkArraysCopyOf.rowCopy _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkArraysCopyOf#rowCopy([[II)[I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkArraysCopyOf.rowCopy.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkArraysCopyOf#rowCopy([[II)[I" _root_.spec.JdkArraysCopyOf.rowCopy [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
