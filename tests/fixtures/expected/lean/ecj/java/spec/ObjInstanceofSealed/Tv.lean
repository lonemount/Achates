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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "classes") 3

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjInstanceofSealed#area(Lspec/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Blank"

achates_tv_class_position _root_.Ir.doc "spec.Blank"

achates_tv_word_vertex _root_.Ir.doc "spec.Blank"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Circle"

achates_tv_class_position _root_.Ir.doc "spec.Circle"

achates_tv_word_vertex _root_.Ir.doc "spec.Circle"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Rect"

achates_tv_class_position _root_.Ir.doc "spec.Rect"

achates_tv_word_vertex _root_.Ir.doc "spec.Rect"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Shape"

achates_tv_class_position _root_.Ir.doc "spec.Shape"

achates_tv_word_vertex _root_.Ir.doc "spec.Shape"

achates_tv_word_class_closed _root_.Ir.doc "spec.Blank"

achates_tv_word_class_closed _root_.Ir.doc "spec.Circle"

achates_tv_word_class_closed _root_.Ir.doc "spec.Rect"

achates_tv_word_class_closed _root_.Ir.doc "spec.Shape"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#area(Lspec/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjInstanceofSealed#area(Lspec/Shape;)I"

achates_tv_active_leaf "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0" ["spec.ObjInstanceofSealed#area(Lspec/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#area(Lspec/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjInstanceofSealed#area(Lspec/Shape;)I") (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjInstanceofSealed#area(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjInstanceofSealed#area(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjInstanceofSealed#area(Lspec/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjInstanceofSealed#area(Lspec/Shape;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjInstanceofSealed#area(Lspec/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#area(Lspec/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#area(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#area(Lspec/Shape;)I"

achates_tv_words _root_.Ir.doc "spec.ObjInstanceofSealed#area(Lspec/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I"

achates_tv_active_leaf "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0" ["spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I") (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I"

achates_tv_words _root_.Ir.doc "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z"

achates_tv_active_leaf "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0" ["spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0") "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z") (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z" (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z" (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z"

achates_tv_route_record _root_.Ir.doc "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0") "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z:0") "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z"

achates_tv_words _root_.Ir.doc "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z"

achates_tv_active_leaf "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0" ["spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0") "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z") (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z" (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z" (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z"

achates_tv_route_record _root_.Ir.doc "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0") "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z:0") "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z"

achates_tv_words _root_.Ir.doc "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z"

achates_tv_active_leaf "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0" ["spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0") "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z") (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z" (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z" (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z"

achates_tv_route_record _root_.Ir.doc "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0") "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z:0") "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z"

achates_tv_words _root_.Ir.doc "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I"

achates_tv_active_leaf "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0" ["spec.ObjInstanceofSealed#kind(Lspec/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I") (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#kind(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I"

achates_tv_words _root_.Ir.doc "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I"

achates_tv_active_leaf "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0" ["spec.ObjInstanceofSealed#negated(Lspec/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I") (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#negated(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I"

achates_tv_words _root_.Ir.doc "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I"

achates_tv_active_leaf "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0" ["spec.ObjInstanceofSealed#radius(Lspec/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I") (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#radius(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I"

achates_tv_words _root_.Ir.doc "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I"

achates_tv_activation_root _root_.Ir.doc "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I"

achates_tv_active_leaf "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0" ["spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I") (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I" (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0")

achates_tv_reads _root_.Ir.doc "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I"

achates_tv_route_record _root_.Ir.doc "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0") (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I:0") "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I"

achates_tv_words _root_.Ir.doc "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Shape"

achates_tv_subclass_index _root_.Ir.doc "spec.Shape"

achates_tv_class_node_index _root_.Ir.doc "spec.Shape"

achates_tv_class_last _root_.Ir.doc "spec.Shape"

achates_tv_tree_root _root_.Ir.doc "spec.Shape"

achates_tv_class_fields _root_.Ir.doc "spec.Shape"

achates_tv_class_names _root_.Ir.doc "spec.Shape"

achates_tv_class_chain _root_.Ir.doc "spec.Blank"

achates_tv_subclass_index _root_.Ir.doc "spec.Blank"

achates_tv_class_node_index _root_.Ir.doc "spec.Blank"

achates_tv_class_last _root_.Ir.doc "spec.Blank"

achates_tv_tree_root _root_.Ir.doc "spec.Blank"

achates_tv_class_fields _root_.Ir.doc "spec.Blank"

achates_tv_class_names _root_.Ir.doc "spec.Blank"

achates_tv_class_chain _root_.Ir.doc "spec.Circle"

achates_tv_subclass_index _root_.Ir.doc "spec.Circle"

achates_tv_class_node_index _root_.Ir.doc "spec.Circle"

achates_tv_class_last _root_.Ir.doc "spec.Circle"

achates_tv_tree_root _root_.Ir.doc "spec.Circle"

achates_tv_class_fields _root_.Ir.doc "spec.Circle"

achates_tv_class_names _root_.Ir.doc "spec.Circle"

achates_tv_class_chain _root_.Ir.doc "spec.Rect"

achates_tv_subclass_index _root_.Ir.doc "spec.Rect"

achates_tv_class_node_index _root_.Ir.doc "spec.Rect"

achates_tv_class_last _root_.Ir.doc "spec.Rect"

achates_tv_tree_root _root_.Ir.doc "spec.Rect"

achates_tv_class_fields _root_.Ir.doc "spec.Rect"

achates_tv_class_names _root_.Ir.doc "spec.Rect"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variants _root_.Ir.doc "spec.Rect"

achates_tv_variants _root_.Ir.doc "spec.Circle"

achates_tv_variants _root_.Ir.doc "spec.Blank"

achates_tv_permits_begin _root_.Ir.doc "spec.Shape"

achates_tv_permits_visit _root_.Ir.doc "spec.Shape" 0 "spec.Circle"

achates_tv_permits_visit _root_.Ir.doc "spec.Shape" 1 "spec.Rect"

achates_tv_permits_visit _root_.Ir.doc "spec.Shape" 2 "spec.Blank"

achates_tv_permits_end _root_.Ir.doc "spec.Shape" 3

achates_tv_permits_finish _root_.Ir.doc "spec.Shape" 2 "spec.Blank"

achates_tv_permits_finish _root_.Ir.doc "spec.Shape" 1 "spec.Rect"

achates_tv_permits_finish _root_.Ir.doc "spec.Shape" 0 "spec.Circle"

achates_tv_variants _root_.Ir.doc "spec.Shape"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Shape"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Blank"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Circle"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Rect"

achates_tv_variant_selected _root_.Ir.doc "spec.Blank"

achates_tv_variant_selected _root_.Ir.doc "spec.Circle"

achates_tv_variant_selected _root_.Ir.doc "spec.Rect"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Shape"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Shape"

achates_tv_tree_fields (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "spec.Shape"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Blank"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Blank"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Circle"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Circle"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Rect"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Rect"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "spec.Rect")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "spec.Circle")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_variant_values% _root_.Ir.doc "spec.Blank")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 3)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") false (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Shape"

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "spec.Rect")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "spec.Circle")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_variant_values% _root_.Ir.doc "spec.Blank")

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 3)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 2)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 1)

achates_tv_class_type_list (achates_tv_ir% _root_.Ir.doc "doc") true (achates_tv_permit_values% _root_.Ir.doc "spec.Shape" 0)

achates_tv_class_type_tree (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Shape"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Shape"

achates_tv_value_fields _root_.Ir.doc "spec.Blank"

achates_tv_value_fields _root_.Ir.doc "spec.Circle"

achates_tv_value_fields _root_.Ir.doc "spec.Rect"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Blank"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Circle"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Rect"

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment_slice% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Shape" (achates_tv_variant_values% _root_.Ir.doc "spec.Shape")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_class_segment% (achates_tv_ir% _root_.Ir.doc "doc") 0) "spec.Shape" (achates_tv_variant_values% _root_.Ir.doc "spec.Shape")

achates_tv_decoder_node (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes") "spec.Shape" (achates_tv_variant_values% _root_.Ir.doc "spec.Shape")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjInstanceofSealed#area(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.area

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.both

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z" _root_.spec.ObjInstanceofSealed.isBlank

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z" _root_.spec.ObjInstanceofSealed.isCircle

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z" _root_.spec.ObjInstanceofSealed.isShape

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.kind

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.negated

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.radius

achates_tv_scalar_entry _root_.Ir.doc "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.radiusCast

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#area(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.area _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#area(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.area _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjInstanceofSealed#area(Lspec/Shape;)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.test,narrow,op.icmpeq,op.icmpne,op.imul,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjInstanceofSealed.area.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjInstanceofSealed#area(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.area [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.both _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.both _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.test,op.iadd,op.icmpne,place.local,sealed,stmt.assign,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjInstanceofSealed.both.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjInstanceofSealed#both(Lspec/Shape;Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.both [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z" _root_.spec.ObjInstanceofSealed.isBlank _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z" _root_.spec.ObjInstanceofSealed.isBlank _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z"
-- tv-kinds: expr.conv,expr.load,expr.test,op.toBool,place.local,sealed,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem spec.ObjInstanceofSealed.isBlank.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjInstanceofSealed#isBlank(Lspec/Shape;)Z" _root_.spec.ObjInstanceofSealed.isBlank [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z" _root_.spec.ObjInstanceofSealed.isCircle _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z" _root_.spec.ObjInstanceofSealed.isCircle _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z"
-- tv-kinds: expr.conv,expr.load,expr.test,op.toBool,place.local,sealed,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem spec.ObjInstanceofSealed.isCircle.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjInstanceofSealed#isCircle(Lspec/Shape;)Z" _root_.spec.ObjInstanceofSealed.isCircle [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z" _root_.spec.ObjInstanceofSealed.isShape _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z" _root_.spec.ObjInstanceofSealed.isShape _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z"
-- tv-kinds: expr.conv,expr.load,expr.test,op.toBool,place.local,sealed,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem spec.ObjInstanceofSealed.isShape.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjInstanceofSealed#isShape(Lspec/Shape;)Z" _root_.spec.ObjInstanceofSealed.isShape [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.kind _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.kind _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,op.icmpeq,op.icmpne,place.local,sealed,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjInstanceofSealed.kind.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjInstanceofSealed#kind(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.kind [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.negated _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.negated _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.test,narrow,op.iadd,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjInstanceofSealed.negated.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjInstanceofSealed#negated(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.negated [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.radius _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.radius _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjInstanceofSealed.radius.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjInstanceofSealed#radius(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.radius [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.radiusCast _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.radiusCast _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.test,narrow,op.icmpeq,place.field,place.local,sealed,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.ObjInstanceofSealed.radiusCast.tv : _root_.Sem.tv _root_.Ir.doc "spec.ObjInstanceofSealed#radiusCast(Lspec/Shape;)I" _root_.spec.ObjInstanceofSealed.radiusCast [] [(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom] := by
  achates_tv
