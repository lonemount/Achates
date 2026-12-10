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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#addInt(SI)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#addLong(SJ)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#addOne(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#decr(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#incr(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#mulInt(SI)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#mulTwo(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#postIncValue(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#preIncValue(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#scaleAll([SI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#shl1(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#shr1(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#subOne(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#sumShorts([S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#ushr1(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompoundKt#xorMask(SI)S"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#addInt(SI)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#addLong(SJ)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#addOne(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#decr(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#incr(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#mulInt(SI)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#mulTwo(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#postIncValue(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#preIncValue(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#scaleAll([SI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#shl1(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#shr1(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#subOne(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#sumShorts([S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#ushr1(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#xorMask(SI)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#addInt(SI)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0" ["tricky.TrickyShortCompoundKt#addInt(SI)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0") "tricky.TrickyShortCompoundKt#addInt(SI)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#addInt(SI)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#addInt(SI)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#addInt(SI)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#addInt(SI)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#addInt(SI)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#addInt(SI)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0") "tricky.TrickyShortCompoundKt#addInt(SI)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addInt(SI)S:0") "tricky.TrickyShortCompoundKt#addInt(SI)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#addInt(SI)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#addLong(SJ)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0" ["tricky.TrickyShortCompoundKt#addLong(SJ)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0") "tricky.TrickyShortCompoundKt#addLong(SJ)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#addLong(SJ)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#addLong(SJ)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#addLong(SJ)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#addLong(SJ)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#addLong(SJ)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#addLong(SJ)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0") "tricky.TrickyShortCompoundKt#addLong(SJ)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addLong(SJ)S:0") "tricky.TrickyShortCompoundKt#addLong(SJ)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#addLong(SJ)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#addOne(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#addOne(S)S:0" ["tricky.TrickyShortCompoundKt#addOne(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0") "tricky.TrickyShortCompoundKt#addOne(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#addOne(S)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#addOne(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#addOne(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#addOne(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#addOne(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#addOne(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0") "tricky.TrickyShortCompoundKt#addOne(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#addOne(S)S:0") "tricky.TrickyShortCompoundKt#addOne(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#addOne(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#decr(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#decr(S)S:0" ["tricky.TrickyShortCompoundKt#decr(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0") "tricky.TrickyShortCompoundKt#decr(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#decr(S)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#decr(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#decr(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#decr(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#decr(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#decr(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0") "tricky.TrickyShortCompoundKt#decr(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#decr(S)S:0") "tricky.TrickyShortCompoundKt#decr(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#decr(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#incr(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#incr(S)S:0" ["tricky.TrickyShortCompoundKt#incr(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0") "tricky.TrickyShortCompoundKt#incr(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#incr(S)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#incr(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#incr(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#incr(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#incr(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#incr(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0") "tricky.TrickyShortCompoundKt#incr(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#incr(S)S:0") "tricky.TrickyShortCompoundKt#incr(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#incr(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulInt(SI)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0" ["tricky.TrickyShortCompoundKt#mulInt(SI)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0") "tricky.TrickyShortCompoundKt#mulInt(SI)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulInt(SI)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulInt(SI)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulInt(SI)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulInt(SI)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulInt(SI)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulInt(SI)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0") "tricky.TrickyShortCompoundKt#mulInt(SI)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulInt(SI)S:0") "tricky.TrickyShortCompoundKt#mulInt(SI)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulInt(SI)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulTwo(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0" ["tricky.TrickyShortCompoundKt#mulTwo(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0") "tricky.TrickyShortCompoundKt#mulTwo(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulTwo(S)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulTwo(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulTwo(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulTwo(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulTwo(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulTwo(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0") "tricky.TrickyShortCompoundKt#mulTwo(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#mulTwo(S)S:0") "tricky.TrickyShortCompoundKt#mulTwo(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulTwo(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#postIncValue(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0" ["tricky.TrickyShortCompoundKt#postIncValue(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0") "tricky.TrickyShortCompoundKt#postIncValue(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#postIncValue(S)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#postIncValue(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#postIncValue(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#postIncValue(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#postIncValue(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#postIncValue(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0") "tricky.TrickyShortCompoundKt#postIncValue(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#postIncValue(S)S:0") "tricky.TrickyShortCompoundKt#postIncValue(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#postIncValue(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#preIncValue(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0" ["tricky.TrickyShortCompoundKt#preIncValue(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0") "tricky.TrickyShortCompoundKt#preIncValue(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#preIncValue(S)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#preIncValue(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#preIncValue(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#preIncValue(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#preIncValue(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#preIncValue(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0") "tricky.TrickyShortCompoundKt#preIncValue(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#preIncValue(S)S:0") "tricky.TrickyShortCompoundKt#preIncValue(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#preIncValue(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#scaleAll([SI)V"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0" ["tricky.TrickyShortCompoundKt#scaleAll([SI)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0") "tricky.TrickyShortCompoundKt#scaleAll([SI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#scaleAll([SI)V") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#scaleAll([SI)V" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#scaleAll([SI)V" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#scaleAll([SI)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#scaleAll([SI)V"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#scaleAll([SI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0") "tricky.TrickyShortCompoundKt#scaleAll([SI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#scaleAll([SI)V:0") "tricky.TrickyShortCompoundKt#scaleAll([SI)V"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#scaleAll([SI)V"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#shl1(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#shl1(S)S:0" ["tricky.TrickyShortCompoundKt#shl1(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0") "tricky.TrickyShortCompoundKt#shl1(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#shl1(S)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#shl1(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#shl1(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#shl1(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#shl1(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#shl1(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0") "tricky.TrickyShortCompoundKt#shl1(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shl1(S)S:0") "tricky.TrickyShortCompoundKt#shl1(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#shl1(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#shr1(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#shr1(S)S:0" ["tricky.TrickyShortCompoundKt#shr1(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0") "tricky.TrickyShortCompoundKt#shr1(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#shr1(S)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#shr1(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#shr1(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#shr1(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#shr1(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#shr1(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0") "tricky.TrickyShortCompoundKt#shr1(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#shr1(S)S:0") "tricky.TrickyShortCompoundKt#shr1(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#shr1(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#subOne(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#subOne(S)S:0" ["tricky.TrickyShortCompoundKt#subOne(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0") "tricky.TrickyShortCompoundKt#subOne(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#subOne(S)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#subOne(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#subOne(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#subOne(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#subOne(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#subOne(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0") "tricky.TrickyShortCompoundKt#subOne(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#subOne(S)S:0") "tricky.TrickyShortCompoundKt#subOne(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#subOne(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#sumShorts([S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0" ["tricky.TrickyShortCompoundKt#sumShorts([S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0") "tricky.TrickyShortCompoundKt#sumShorts([S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#sumShorts([S)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#sumShorts([S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#sumShorts([S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#sumShorts([S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#sumShorts([S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#sumShorts([S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0") "tricky.TrickyShortCompoundKt#sumShorts([S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#sumShorts([S)S:0") "tricky.TrickyShortCompoundKt#sumShorts([S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#sumShorts([S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#ushr1(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0" ["tricky.TrickyShortCompoundKt#ushr1(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0") "tricky.TrickyShortCompoundKt#ushr1(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#ushr1(S)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#ushr1(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#ushr1(S)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#ushr1(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#ushr1(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#ushr1(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0") "tricky.TrickyShortCompoundKt#ushr1(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#ushr1(S)S:0") "tricky.TrickyShortCompoundKt#ushr1(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#ushr1(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompoundKt#xorMask(SI)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0" ["tricky.TrickyShortCompoundKt#xorMask(SI)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0") "tricky.TrickyShortCompoundKt#xorMask(SI)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompoundKt#xorMask(SI)S") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompoundKt#xorMask(SI)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompoundKt#xorMask(SI)S" (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#xorMask(SI)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompoundKt#xorMask(SI)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompoundKt#xorMask(SI)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0") "tricky.TrickyShortCompoundKt#xorMask(SI)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompoundKt#xorMask(SI)S:0") "tricky.TrickyShortCompoundKt#xorMask(SI)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompoundKt#xorMask(SI)S"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyShortCompoundKt.scaleAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.TrickyShortCompoundKt.scaleAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyShortCompoundKt.scaleAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyShortCompoundKt.sumShorts.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.TrickyShortCompoundKt.sumShorts.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyShortCompoundKt.sumShorts.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#addInt(SI)S" _root_.tricky.TrickyShortCompoundKt.addInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#addLong(SJ)S" _root_.tricky.TrickyShortCompoundKt.addLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#addOne(S)S" _root_.tricky.TrickyShortCompoundKt.addOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#decr(S)S" _root_.tricky.TrickyShortCompoundKt.decr

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#incr(S)S" _root_.tricky.TrickyShortCompoundKt.incr

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulInt(SI)S" _root_.tricky.TrickyShortCompoundKt.mulInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulTwo(S)S" _root_.tricky.TrickyShortCompoundKt.mulTwo

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#postIncValue(S)S" _root_.tricky.TrickyShortCompoundKt.postIncValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#preIncValue(S)S" _root_.tricky.TrickyShortCompoundKt.preIncValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#scaleAll([SI)V" _root_.tricky.TrickyShortCompoundKt.scaleAll

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#shl1(S)S" _root_.tricky.TrickyShortCompoundKt.shl1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#shr1(S)S" _root_.tricky.TrickyShortCompoundKt.shr1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#subOne(S)S" _root_.tricky.TrickyShortCompoundKt.subOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#sumShorts([S)S" _root_.tricky.TrickyShortCompoundKt.sumShorts

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#ushr1(S)S" _root_.tricky.TrickyShortCompoundKt.ushr1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompoundKt#xorMask(SI)S" _root_.tricky.TrickyShortCompoundKt.xorMask

-- tv-method: "tricky.TrickyShortCompoundKt#addInt(SI)S"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.addInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#addInt(SI)S" _root_.tricky.TrickyShortCompoundKt.addInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#addLong(SJ)S"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.i2s,op.l2i,op.ladd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.J,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.addLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#addLong(SJ)S" _root_.tricky.TrickyShortCompoundKt.addLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#addOne(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.addOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#addOne(S)S" _root_.tricky.TrickyShortCompoundKt.addOne [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#decr(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.decr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#decr(S)S" _root_.tricky.TrickyShortCompoundKt.decr [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#incr(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.incr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#incr(S)S" _root_.tricky.TrickyShortCompoundKt.incr [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#mulInt(SI)S"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.imul,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.mulInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulInt(SI)S" _root_.tricky.TrickyShortCompoundKt.mulInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#mulTwo(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.imul,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.mulTwo.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#mulTwo(S)S" _root_.tricky.TrickyShortCompoundKt.mulTwo [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#postIncValue(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.postIncValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#postIncValue(S)S" _root_.tricky.TrickyShortCompoundKt.postIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#preIncValue(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.preIncValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#preIncValue(S)S" _root_.tricky.TrickyShortCompoundKt.preIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#scaleAll([SI)V" _root_.tricky.TrickyShortCompoundKt.scaleAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#scaleAll([SI)V" _root_.tricky.TrickyShortCompoundKt.scaleAll _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyShortCompoundKt#scaleAll([SI)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.scaleAll.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#scaleAll([SI)V" _root_.tricky.TrickyShortCompoundKt.scaleAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#shl1(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.ishl,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.shl1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#shl1(S)S" _root_.tricky.TrickyShortCompoundKt.shl1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#shr1(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.ishr,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.shr1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#shr1(S)S" _root_.tricky.TrickyShortCompoundKt.shr1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#subOne(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.isub,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.subOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#subOne(S)S" _root_.tricky.TrickyShortCompoundKt.subOne [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#sumShorts([S)S" _root_.tricky.TrickyShortCompoundKt.sumShorts _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompoundKt#sumShorts([S)S" _root_.tricky.TrickyShortCompoundKt.sumShorts _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyShortCompoundKt#sumShorts([S)S"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.icmpge,op.toShort,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.sumShorts.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#sumShorts([S)S" _root_.tricky.TrickyShortCompoundKt.sumShorts [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#ushr1(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iushr,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.ushr1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#ushr1(S)S" _root_.tricky.TrickyShortCompoundKt.ushr1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompoundKt#xorMask(SI)S"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.ixor,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompoundKt.xorMask.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompoundKt#xorMask(SI)S" _root_.tricky.TrickyShortCompoundKt.xorMask [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
