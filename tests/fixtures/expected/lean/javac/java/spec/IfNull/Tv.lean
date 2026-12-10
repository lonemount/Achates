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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfNull#byteNull([B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfNull#firstOrMinusOne([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfNull#isNull([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfNull#lengthOrZero([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfNull#longNull([J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfNull#notNull([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfNull#rowsOrMinusOne([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfNull#twoNull([I[I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#byteNull([B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#firstOrMinusOne([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#isNull([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#lengthOrZero([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#longNull([J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#notNull([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#rowsOrMinusOne([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#twoNull([I[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfNull#byteNull([B)I"

achates_tv_active_leaf "active:spec.IfNull#byteNull([B)I:0" ["spec.IfNull#byteNull([B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0") "spec.IfNull#byteNull([B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfNull#byteNull([B)I") (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0") (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfNull#byteNull([B)I" (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfNull#byteNull([B)I" (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfNull#byteNull([B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfNull#byteNull([B)I"

achates_tv_route_record _root_.Ir.doc "spec.IfNull#byteNull([B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0") "spec.IfNull#byteNull([B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0") (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#byteNull([B)I:0") "spec.IfNull#byteNull([B)I"

achates_tv_words _root_.Ir.doc "spec.IfNull#byteNull([B)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfNull#firstOrMinusOne([I)I"

achates_tv_active_leaf "active:spec.IfNull#firstOrMinusOne([I)I:0" ["spec.IfNull#firstOrMinusOne([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0") "spec.IfNull#firstOrMinusOne([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfNull#firstOrMinusOne([I)I") (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0") (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfNull#firstOrMinusOne([I)I" (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfNull#firstOrMinusOne([I)I" (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfNull#firstOrMinusOne([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfNull#firstOrMinusOne([I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfNull#firstOrMinusOne([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0") "spec.IfNull#firstOrMinusOne([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0") (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#firstOrMinusOne([I)I:0") "spec.IfNull#firstOrMinusOne([I)I"

achates_tv_words _root_.Ir.doc "spec.IfNull#firstOrMinusOne([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfNull#isNull([I)I"

achates_tv_active_leaf "active:spec.IfNull#isNull([I)I:0" ["spec.IfNull#isNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfNull#isNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfNull#isNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfNull#isNull([I)I:0") "spec.IfNull#isNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfNull#isNull([I)I") (achates_tv_active% "active:spec.IfNull#isNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#isNull([I)I:0") (achates_tv_active% "active:spec.IfNull#isNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#isNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfNull#isNull([I)I" (achates_tv_active% "active:spec.IfNull#isNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfNull#isNull([I)I" (achates_tv_active% "active:spec.IfNull#isNull([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfNull#isNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfNull#isNull([I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfNull#isNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#isNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#isNull([I)I:0") "spec.IfNull#isNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#isNull([I)I:0") (achates_tv_active% "active:spec.IfNull#isNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#isNull([I)I:0") "spec.IfNull#isNull([I)I"

achates_tv_words _root_.Ir.doc "spec.IfNull#isNull([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfNull#lengthOrZero([I)I"

achates_tv_active_leaf "active:spec.IfNull#lengthOrZero([I)I:0" ["spec.IfNull#lengthOrZero([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0") "spec.IfNull#lengthOrZero([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfNull#lengthOrZero([I)I") (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0") (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfNull#lengthOrZero([I)I" (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfNull#lengthOrZero([I)I" (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfNull#lengthOrZero([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfNull#lengthOrZero([I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfNull#lengthOrZero([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0") "spec.IfNull#lengthOrZero([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0") (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#lengthOrZero([I)I:0") "spec.IfNull#lengthOrZero([I)I"

achates_tv_words _root_.Ir.doc "spec.IfNull#lengthOrZero([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfNull#longNull([J)I"

achates_tv_active_leaf "active:spec.IfNull#longNull([J)I:0" ["spec.IfNull#longNull([J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfNull#longNull([J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfNull#longNull([J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfNull#longNull([J)I:0") "spec.IfNull#longNull([J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfNull#longNull([J)I") (achates_tv_active% "active:spec.IfNull#longNull([J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#longNull([J)I:0") (achates_tv_active% "active:spec.IfNull#longNull([J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#longNull([J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfNull#longNull([J)I" (achates_tv_active% "active:spec.IfNull#longNull([J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfNull#longNull([J)I" (achates_tv_active% "active:spec.IfNull#longNull([J)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfNull#longNull([J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfNull#longNull([J)I"

achates_tv_route_record _root_.Ir.doc "spec.IfNull#longNull([J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#longNull([J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#longNull([J)I:0") "spec.IfNull#longNull([J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#longNull([J)I:0") (achates_tv_active% "active:spec.IfNull#longNull([J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#longNull([J)I:0") "spec.IfNull#longNull([J)I"

achates_tv_words _root_.Ir.doc "spec.IfNull#longNull([J)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfNull#notNull([I)I"

achates_tv_active_leaf "active:spec.IfNull#notNull([I)I:0" ["spec.IfNull#notNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfNull#notNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfNull#notNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfNull#notNull([I)I:0") "spec.IfNull#notNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfNull#notNull([I)I") (achates_tv_active% "active:spec.IfNull#notNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#notNull([I)I:0") (achates_tv_active% "active:spec.IfNull#notNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#notNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfNull#notNull([I)I" (achates_tv_active% "active:spec.IfNull#notNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfNull#notNull([I)I" (achates_tv_active% "active:spec.IfNull#notNull([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfNull#notNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfNull#notNull([I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfNull#notNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#notNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#notNull([I)I:0") "spec.IfNull#notNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#notNull([I)I:0") (achates_tv_active% "active:spec.IfNull#notNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#notNull([I)I:0") "spec.IfNull#notNull([I)I"

achates_tv_words _root_.Ir.doc "spec.IfNull#notNull([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfNull#rowsOrMinusOne([[I)I"

achates_tv_active_leaf "active:spec.IfNull#rowsOrMinusOne([[I)I:0" ["spec.IfNull#rowsOrMinusOne([[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0") "spec.IfNull#rowsOrMinusOne([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfNull#rowsOrMinusOne([[I)I") (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0") (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfNull#rowsOrMinusOne([[I)I" (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfNull#rowsOrMinusOne([[I)I" (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfNull#rowsOrMinusOne([[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfNull#rowsOrMinusOne([[I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfNull#rowsOrMinusOne([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0") "spec.IfNull#rowsOrMinusOne([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0") (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#rowsOrMinusOne([[I)I:0") "spec.IfNull#rowsOrMinusOne([[I)I"

achates_tv_words _root_.Ir.doc "spec.IfNull#rowsOrMinusOne([[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfNull#twoNull([I[I)I"

achates_tv_active_leaf "active:spec.IfNull#twoNull([I[I)I:0" ["spec.IfNull#twoNull([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0") "spec.IfNull#twoNull([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfNull#twoNull([I[I)I") (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0") (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfNull#twoNull([I[I)I" (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfNull#twoNull([I[I)I" (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfNull#twoNull([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfNull#twoNull([I[I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfNull#twoNull([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0") "spec.IfNull#twoNull([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0") (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfNull#twoNull([I[I)I:0") "spec.IfNull#twoNull([I[I)I"

achates_tv_words _root_.Ir.doc "spec.IfNull#twoNull([I[I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.IfNull#byteNull([B)I" _root_.spec.IfNull.byteNull

achates_tv_scalar_entry _root_.Ir.doc "spec.IfNull#firstOrMinusOne([I)I" _root_.spec.IfNull.firstOrMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.IfNull#isNull([I)I" _root_.spec.IfNull.isNull

achates_tv_scalar_entry _root_.Ir.doc "spec.IfNull#lengthOrZero([I)I" _root_.spec.IfNull.lengthOrZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IfNull#longNull([J)I" _root_.spec.IfNull.longNull

achates_tv_scalar_entry _root_.Ir.doc "spec.IfNull#notNull([I)I" _root_.spec.IfNull.notNull

achates_tv_scalar_entry _root_.Ir.doc "spec.IfNull#rowsOrMinusOne([[I)I" _root_.spec.IfNull.rowsOrMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.IfNull#twoNull([I[I)I" _root_.spec.IfNull.twoNull

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#byteNull([B)I" _root_.spec.IfNull.byteNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#byteNull([B)I" _root_.spec.IfNull.byteNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.IfNull#byteNull([B)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,op.isnull,place.local,stmt.check.nonnull,stmt.if,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.IfNull.byteNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfNull#byteNull([B)I" _root_.spec.IfNull.byteNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#firstOrMinusOne([I)I" _root_.spec.IfNull.firstOrMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#firstOrMinusOne([I)I" _root_.spec.IfNull.firstOrMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.IfNull#firstOrMinusOne([I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.const,expr.load,op.icmpgt,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.IfNull.firstOrMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfNull#firstOrMinusOne([I)I" _root_.spec.IfNull.firstOrMinusOne [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#isNull([I)I" _root_.spec.IfNull.isNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#isNull([I)I" _root_.spec.IfNull.isNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.IfNull#isNull([I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.IfNull.isNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfNull#isNull([I)I" _root_.spec.IfNull.isNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#lengthOrZero([I)I" _root_.spec.IfNull.lengthOrZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#lengthOrZero([I)I" _root_.spec.IfNull.lengthOrZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.IfNull#lengthOrZero([I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,op.isnull,place.local,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.IfNull.lengthOrZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfNull#lengthOrZero([I)I" _root_.spec.IfNull.lengthOrZero [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#longNull([J)I" _root_.spec.IfNull.longNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#longNull([J)I" _root_.spec.IfNull.longNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.IfNull#longNull([J)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.conv,expr.load,op.l2i,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.IfNull.longNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfNull#longNull([J)I" _root_.spec.IfNull.longNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#notNull([I)I" _root_.spec.IfNull.notNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#notNull([I)I" _root_.spec.IfNull.notNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.IfNull#notNull([I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.isnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.IfNull.notNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfNull#notNull([I)I" _root_.spec.IfNull.notNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#rowsOrMinusOne([[I)I" _root_.spec.IfNull.rowsOrMinusOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#rowsOrMinusOne([[I)I" _root_.spec.IfNull.rowsOrMinusOne _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.IfNull#rowsOrMinusOne([[I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.IfNull.rowsOrMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfNull#rowsOrMinusOne([[I)I" _root_.spec.IfNull.rowsOrMinusOne [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#twoNull([I[I)I" _root_.spec.IfNull.twoNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfNull#twoNull([I[I)I" _root_.spec.IfNull.twoNull _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.IfNull#twoNull([I[I)I"
-- tv-kinds: cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.notnull,place.local,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.IfNull.twoNull.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfNull#twoNull([I[I)I" _root_.spec.IfNull.twoNull [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
