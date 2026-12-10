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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#addInt(SI)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#addLong(SJ)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#addOne(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#decr(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#incr(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#mulInt(SI)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#mulTwo(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#postIncValue(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#preIncValue(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#scaleAll([SI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#shl1(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#shr1(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#subOne(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#sumShorts([S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#ushr1(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyShortCompound#xorMask(SI)S"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#addInt(SI)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#addLong(SJ)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#addOne(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#decr(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#incr(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#mulInt(SI)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#mulTwo(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#postIncValue(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#preIncValue(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#scaleAll([SI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#shl1(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#shr1(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#subOne(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#sumShorts([S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#ushr1(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#xorMask(SI)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#addInt(SI)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#addInt(SI)S:0" ["tricky.TrickyShortCompound#addInt(SI)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0") "tricky.TrickyShortCompound#addInt(SI)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#addInt(SI)S") (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#addInt(SI)S" (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#addInt(SI)S" (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#addInt(SI)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#addInt(SI)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#addInt(SI)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0") "tricky.TrickyShortCompound#addInt(SI)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addInt(SI)S:0") "tricky.TrickyShortCompound#addInt(SI)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#addInt(SI)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#addLong(SJ)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#addLong(SJ)S:0" ["tricky.TrickyShortCompound#addLong(SJ)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0") "tricky.TrickyShortCompound#addLong(SJ)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#addLong(SJ)S") (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#addLong(SJ)S" (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#addLong(SJ)S" (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#addLong(SJ)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#addLong(SJ)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#addLong(SJ)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0") "tricky.TrickyShortCompound#addLong(SJ)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addLong(SJ)S:0") "tricky.TrickyShortCompound#addLong(SJ)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#addLong(SJ)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#addOne(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#addOne(S)S:0" ["tricky.TrickyShortCompound#addOne(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0") "tricky.TrickyShortCompound#addOne(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#addOne(S)S") (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#addOne(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#addOne(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#addOne(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#addOne(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#addOne(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0") "tricky.TrickyShortCompound#addOne(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#addOne(S)S:0") "tricky.TrickyShortCompound#addOne(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#addOne(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#decr(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#decr(S)S:0" ["tricky.TrickyShortCompound#decr(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0") "tricky.TrickyShortCompound#decr(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#decr(S)S") (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#decr(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#decr(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#decr(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#decr(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#decr(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0") "tricky.TrickyShortCompound#decr(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#decr(S)S:0") "tricky.TrickyShortCompound#decr(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#decr(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#incr(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#incr(S)S:0" ["tricky.TrickyShortCompound#incr(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0") "tricky.TrickyShortCompound#incr(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#incr(S)S") (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#incr(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#incr(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#incr(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#incr(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#incr(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0") "tricky.TrickyShortCompound#incr(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#incr(S)S:0") "tricky.TrickyShortCompound#incr(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#incr(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#mulInt(SI)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#mulInt(SI)S:0" ["tricky.TrickyShortCompound#mulInt(SI)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0") "tricky.TrickyShortCompound#mulInt(SI)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#mulInt(SI)S") (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#mulInt(SI)S" (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#mulInt(SI)S" (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#mulInt(SI)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#mulInt(SI)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#mulInt(SI)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0") "tricky.TrickyShortCompound#mulInt(SI)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#mulInt(SI)S:0") "tricky.TrickyShortCompound#mulInt(SI)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#mulInt(SI)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#mulTwo(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#mulTwo(S)S:0" ["tricky.TrickyShortCompound#mulTwo(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0") "tricky.TrickyShortCompound#mulTwo(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#mulTwo(S)S") (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#mulTwo(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#mulTwo(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#mulTwo(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#mulTwo(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#mulTwo(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0") "tricky.TrickyShortCompound#mulTwo(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#mulTwo(S)S:0") "tricky.TrickyShortCompound#mulTwo(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#mulTwo(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#postIncValue(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#postIncValue(S)S:0" ["tricky.TrickyShortCompound#postIncValue(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0") "tricky.TrickyShortCompound#postIncValue(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#postIncValue(S)S") (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#postIncValue(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#postIncValue(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#postIncValue(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#postIncValue(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#postIncValue(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0") "tricky.TrickyShortCompound#postIncValue(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#postIncValue(S)S:0") "tricky.TrickyShortCompound#postIncValue(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#postIncValue(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#preIncValue(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#preIncValue(S)S:0" ["tricky.TrickyShortCompound#preIncValue(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0") "tricky.TrickyShortCompound#preIncValue(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#preIncValue(S)S") (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#preIncValue(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#preIncValue(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#preIncValue(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#preIncValue(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#preIncValue(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0") "tricky.TrickyShortCompound#preIncValue(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#preIncValue(S)S:0") "tricky.TrickyShortCompound#preIncValue(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#preIncValue(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#scaleAll([SI)V"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#scaleAll([SI)V:0" ["tricky.TrickyShortCompound#scaleAll([SI)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0") "tricky.TrickyShortCompound#scaleAll([SI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#scaleAll([SI)V") (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0") (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#scaleAll([SI)V" (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#scaleAll([SI)V" (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#scaleAll([SI)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#scaleAll([SI)V"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#scaleAll([SI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0") "tricky.TrickyShortCompound#scaleAll([SI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0") (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#scaleAll([SI)V:0") "tricky.TrickyShortCompound#scaleAll([SI)V"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#scaleAll([SI)V"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#shl1(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#shl1(S)S:0" ["tricky.TrickyShortCompound#shl1(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0") "tricky.TrickyShortCompound#shl1(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#shl1(S)S") (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#shl1(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#shl1(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#shl1(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#shl1(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#shl1(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0") "tricky.TrickyShortCompound#shl1(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#shl1(S)S:0") "tricky.TrickyShortCompound#shl1(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#shl1(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#shr1(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#shr1(S)S:0" ["tricky.TrickyShortCompound#shr1(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0") "tricky.TrickyShortCompound#shr1(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#shr1(S)S") (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#shr1(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#shr1(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#shr1(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#shr1(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#shr1(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0") "tricky.TrickyShortCompound#shr1(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#shr1(S)S:0") "tricky.TrickyShortCompound#shr1(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#shr1(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#subOne(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#subOne(S)S:0" ["tricky.TrickyShortCompound#subOne(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0") "tricky.TrickyShortCompound#subOne(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#subOne(S)S") (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#subOne(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#subOne(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#subOne(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#subOne(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#subOne(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0") "tricky.TrickyShortCompound#subOne(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#subOne(S)S:0") "tricky.TrickyShortCompound#subOne(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#subOne(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#sumShorts([S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#sumShorts([S)S:0" ["tricky.TrickyShortCompound#sumShorts([S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0") "tricky.TrickyShortCompound#sumShorts([S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#sumShorts([S)S") (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#sumShorts([S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#sumShorts([S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#sumShorts([S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#sumShorts([S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#sumShorts([S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0") "tricky.TrickyShortCompound#sumShorts([S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#sumShorts([S)S:0") "tricky.TrickyShortCompound#sumShorts([S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#sumShorts([S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#ushr1(S)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#ushr1(S)S:0" ["tricky.TrickyShortCompound#ushr1(S)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0") "tricky.TrickyShortCompound#ushr1(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#ushr1(S)S") (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#ushr1(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#ushr1(S)S" (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#ushr1(S)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#ushr1(S)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#ushr1(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0") "tricky.TrickyShortCompound#ushr1(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#ushr1(S)S:0") "tricky.TrickyShortCompound#ushr1(S)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#ushr1(S)S"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyShortCompound#xorMask(SI)S"

achates_tv_active_leaf "active:tricky.TrickyShortCompound#xorMask(SI)S:0" ["tricky.TrickyShortCompound#xorMask(SI)S"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0") "tricky.TrickyShortCompound#xorMask(SI)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyShortCompound#xorMask(SI)S") (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyShortCompound#xorMask(SI)S" (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyShortCompound#xorMask(SI)S" (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyShortCompound#xorMask(SI)S"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyShortCompound#xorMask(SI)S"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyShortCompound#xorMask(SI)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0") "tricky.TrickyShortCompound#xorMask(SI)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0") (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyShortCompound#xorMask(SI)S:0") "tricky.TrickyShortCompound#xorMask(SI)S"

achates_tv_words _root_.Ir.doc "tricky.TrickyShortCompound#xorMask(SI)S"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyShortCompound.scaleAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.TrickyShortCompound.scaleAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyShortCompound.scaleAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyShortCompound.sumShorts.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.TrickyShortCompound.sumShorts.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyShortCompound.sumShorts.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#addInt(SI)S" _root_.tricky.TrickyShortCompound.addInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#addLong(SJ)S" _root_.tricky.TrickyShortCompound.addLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#addOne(S)S" _root_.tricky.TrickyShortCompound.addOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#decr(S)S" _root_.tricky.TrickyShortCompound.decr

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#incr(S)S" _root_.tricky.TrickyShortCompound.incr

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#mulInt(SI)S" _root_.tricky.TrickyShortCompound.mulInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#mulTwo(S)S" _root_.tricky.TrickyShortCompound.mulTwo

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#postIncValue(S)S" _root_.tricky.TrickyShortCompound.postIncValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#preIncValue(S)S" _root_.tricky.TrickyShortCompound.preIncValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#scaleAll([SI)V" _root_.tricky.TrickyShortCompound.scaleAll

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#shl1(S)S" _root_.tricky.TrickyShortCompound.shl1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#shr1(S)S" _root_.tricky.TrickyShortCompound.shr1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#subOne(S)S" _root_.tricky.TrickyShortCompound.subOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#sumShorts([S)S" _root_.tricky.TrickyShortCompound.sumShorts

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#ushr1(S)S" _root_.tricky.TrickyShortCompound.ushr1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyShortCompound#xorMask(SI)S" _root_.tricky.TrickyShortCompound.xorMask

-- tv-method: "tricky.TrickyShortCompound#addInt(SI)S"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.addInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#addInt(SI)S" _root_.tricky.TrickyShortCompound.addInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#addLong(SJ)S"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.i2s,op.l2i,op.ladd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.J,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.addLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#addLong(SJ)S" _root_.tricky.TrickyShortCompound.addLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#addOne(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.addOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#addOne(S)S" _root_.tricky.TrickyShortCompound.addOne [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#decr(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.isub,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.decr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#decr(S)S" _root_.tricky.TrickyShortCompound.decr [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#incr(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.incr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#incr(S)S" _root_.tricky.TrickyShortCompound.incr [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#mulInt(SI)S"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.imul,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.mulInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#mulInt(SI)S" _root_.tricky.TrickyShortCompound.mulInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#mulTwo(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.imul,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.mulTwo.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#mulTwo(S)S" _root_.tricky.TrickyShortCompound.mulTwo [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#postIncValue(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.postIncValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#postIncValue(S)S" _root_.tricky.TrickyShortCompound.postIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#preIncValue(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.preIncValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#preIncValue(S)S" _root_.tricky.TrickyShortCompound.preIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#scaleAll([SI)V" _root_.tricky.TrickyShortCompound.scaleAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#scaleAll([SI)V" _root_.tricky.TrickyShortCompound.scaleAll _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyShortCompound#scaleAll([SI)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyShortCompound.scaleAll.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#scaleAll([SI)V" _root_.tricky.TrickyShortCompound.scaleAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#shl1(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.ishl,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.shl1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#shl1(S)S" _root_.tricky.TrickyShortCompound.shl1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#shr1(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.ishr,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.shr1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#shr1(S)S" _root_.tricky.TrickyShortCompound.shr1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#subOne(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.isub,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.subOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#subOne(S)S" _root_.tricky.TrickyShortCompound.subOne [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#sumShorts([S)S" _root_.tricky.TrickyShortCompound.sumShorts _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyShortCompound#sumShorts([S)S" _root_.tricky.TrickyShortCompound.sumShorts _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyShortCompound#sumShorts([S)S"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.icmpge,op.toShort,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.S,type.arr
-- tv-covered: yes
theorem tricky.TrickyShortCompound.sumShorts.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#sumShorts([S)S" _root_.tricky.TrickyShortCompound.sumShorts [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#ushr1(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iushr,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.ushr1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#ushr1(S)S" _root_.tricky.TrickyShortCompound.ushr1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyShortCompound#xorMask(SI)S"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2s,op.ixor,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem tricky.TrickyShortCompound.xorMask.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyShortCompound#xorMask(SI)S" _root_.tricky.TrickyShortCompound.xorMask [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
