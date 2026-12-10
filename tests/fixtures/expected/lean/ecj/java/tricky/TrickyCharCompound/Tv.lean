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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#addInt(CI)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#addLong(CJ)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#addOne(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#decr(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#incAsInt(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#incr(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#mulTwo(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#postIncValue(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#preIncValue(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#shiftUpAll([CI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#shl1(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#shr1(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#subOne(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#sumChars([C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyCharCompound#xorMask(CI)C"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#addInt(CI)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#addLong(CJ)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#addOne(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#decr(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#incAsInt(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#incr(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#mulTwo(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#postIncValue(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#preIncValue(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#shiftUpAll([CI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#shl1(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#shr1(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#subOne(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#sumChars([C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#xorMask(CI)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#addInt(CI)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#addInt(CI)C:0" ["tricky.TrickyCharCompound#addInt(CI)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0") "tricky.TrickyCharCompound#addInt(CI)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#addInt(CI)C") (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#addInt(CI)C" (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#addInt(CI)C" (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#addInt(CI)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#addInt(CI)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#addInt(CI)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0") "tricky.TrickyCharCompound#addInt(CI)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addInt(CI)C:0") "tricky.TrickyCharCompound#addInt(CI)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#addInt(CI)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#addLong(CJ)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#addLong(CJ)C:0" ["tricky.TrickyCharCompound#addLong(CJ)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0") "tricky.TrickyCharCompound#addLong(CJ)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#addLong(CJ)C") (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#addLong(CJ)C" (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#addLong(CJ)C" (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#addLong(CJ)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#addLong(CJ)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#addLong(CJ)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0") "tricky.TrickyCharCompound#addLong(CJ)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addLong(CJ)C:0") "tricky.TrickyCharCompound#addLong(CJ)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#addLong(CJ)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#addOne(C)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#addOne(C)C:0" ["tricky.TrickyCharCompound#addOne(C)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0") "tricky.TrickyCharCompound#addOne(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#addOne(C)C") (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#addOne(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#addOne(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#addOne(C)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#addOne(C)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#addOne(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0") "tricky.TrickyCharCompound#addOne(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#addOne(C)C:0") "tricky.TrickyCharCompound#addOne(C)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#addOne(C)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#decr(C)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#decr(C)C:0" ["tricky.TrickyCharCompound#decr(C)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0") "tricky.TrickyCharCompound#decr(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#decr(C)C") (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#decr(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#decr(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#decr(C)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#decr(C)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#decr(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0") "tricky.TrickyCharCompound#decr(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#decr(C)C:0") "tricky.TrickyCharCompound#decr(C)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#decr(C)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#incAsInt(C)I"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#incAsInt(C)I:0" ["tricky.TrickyCharCompound#incAsInt(C)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0") "tricky.TrickyCharCompound#incAsInt(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#incAsInt(C)I") (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0") (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#incAsInt(C)I" (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#incAsInt(C)I" (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#incAsInt(C)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#incAsInt(C)I"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#incAsInt(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0") "tricky.TrickyCharCompound#incAsInt(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0") (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#incAsInt(C)I:0") "tricky.TrickyCharCompound#incAsInt(C)I"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#incAsInt(C)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#incr(C)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#incr(C)C:0" ["tricky.TrickyCharCompound#incr(C)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0") "tricky.TrickyCharCompound#incr(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#incr(C)C") (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#incr(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#incr(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#incr(C)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#incr(C)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#incr(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0") "tricky.TrickyCharCompound#incr(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#incr(C)C:0") "tricky.TrickyCharCompound#incr(C)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#incr(C)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#mulTwo(C)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#mulTwo(C)C:0" ["tricky.TrickyCharCompound#mulTwo(C)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0") "tricky.TrickyCharCompound#mulTwo(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#mulTwo(C)C") (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#mulTwo(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#mulTwo(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#mulTwo(C)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#mulTwo(C)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#mulTwo(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0") "tricky.TrickyCharCompound#mulTwo(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#mulTwo(C)C:0") "tricky.TrickyCharCompound#mulTwo(C)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#mulTwo(C)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#postIncValue(C)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#postIncValue(C)C:0" ["tricky.TrickyCharCompound#postIncValue(C)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0") "tricky.TrickyCharCompound#postIncValue(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#postIncValue(C)C") (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#postIncValue(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#postIncValue(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#postIncValue(C)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#postIncValue(C)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#postIncValue(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0") "tricky.TrickyCharCompound#postIncValue(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#postIncValue(C)C:0") "tricky.TrickyCharCompound#postIncValue(C)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#postIncValue(C)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#preIncValue(C)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#preIncValue(C)C:0" ["tricky.TrickyCharCompound#preIncValue(C)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0") "tricky.TrickyCharCompound#preIncValue(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#preIncValue(C)C") (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#preIncValue(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#preIncValue(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#preIncValue(C)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#preIncValue(C)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#preIncValue(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0") "tricky.TrickyCharCompound#preIncValue(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#preIncValue(C)C:0") "tricky.TrickyCharCompound#preIncValue(C)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#preIncValue(C)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#shiftUpAll([CI)V"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0" ["tricky.TrickyCharCompound#shiftUpAll([CI)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0") "tricky.TrickyCharCompound#shiftUpAll([CI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#shiftUpAll([CI)V") (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0") (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#shiftUpAll([CI)V" (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#shiftUpAll([CI)V" (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#shiftUpAll([CI)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#shiftUpAll([CI)V"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#shiftUpAll([CI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0") "tricky.TrickyCharCompound#shiftUpAll([CI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0") (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shiftUpAll([CI)V:0") "tricky.TrickyCharCompound#shiftUpAll([CI)V"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#shiftUpAll([CI)V"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#shl1(C)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#shl1(C)C:0" ["tricky.TrickyCharCompound#shl1(C)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0") "tricky.TrickyCharCompound#shl1(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#shl1(C)C") (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#shl1(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#shl1(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#shl1(C)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#shl1(C)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#shl1(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0") "tricky.TrickyCharCompound#shl1(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shl1(C)C:0") "tricky.TrickyCharCompound#shl1(C)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#shl1(C)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#shr1(C)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#shr1(C)C:0" ["tricky.TrickyCharCompound#shr1(C)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0") "tricky.TrickyCharCompound#shr1(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#shr1(C)C") (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#shr1(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#shr1(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#shr1(C)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#shr1(C)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#shr1(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0") "tricky.TrickyCharCompound#shr1(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#shr1(C)C:0") "tricky.TrickyCharCompound#shr1(C)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#shr1(C)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#subOne(C)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#subOne(C)C:0" ["tricky.TrickyCharCompound#subOne(C)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0") "tricky.TrickyCharCompound#subOne(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#subOne(C)C") (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#subOne(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#subOne(C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#subOne(C)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#subOne(C)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#subOne(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0") "tricky.TrickyCharCompound#subOne(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#subOne(C)C:0") "tricky.TrickyCharCompound#subOne(C)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#subOne(C)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#sumChars([C)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#sumChars([C)C:0" ["tricky.TrickyCharCompound#sumChars([C)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0") "tricky.TrickyCharCompound#sumChars([C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#sumChars([C)C") (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#sumChars([C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#sumChars([C)C" (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#sumChars([C)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#sumChars([C)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#sumChars([C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0") "tricky.TrickyCharCompound#sumChars([C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#sumChars([C)C:0") "tricky.TrickyCharCompound#sumChars([C)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#sumChars([C)C"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyCharCompound#xorMask(CI)C"

achates_tv_active_leaf "active:tricky.TrickyCharCompound#xorMask(CI)C:0" ["tricky.TrickyCharCompound#xorMask(CI)C"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0") "tricky.TrickyCharCompound#xorMask(CI)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyCharCompound#xorMask(CI)C") (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyCharCompound#xorMask(CI)C" (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyCharCompound#xorMask(CI)C" (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyCharCompound#xorMask(CI)C"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyCharCompound#xorMask(CI)C"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyCharCompound#xorMask(CI)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0") "tricky.TrickyCharCompound#xorMask(CI)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0") (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyCharCompound#xorMask(CI)C:0") "tricky.TrickyCharCompound#xorMask(CI)C"

achates_tv_words _root_.Ir.doc "tricky.TrickyCharCompound#xorMask(CI)C"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyCharCompound.shiftUpAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.TrickyCharCompound.shiftUpAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyCharCompound.shiftUpAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyCharCompound.sumChars.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.TrickyCharCompound.sumChars.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyCharCompound.sumChars.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#addInt(CI)C" _root_.tricky.TrickyCharCompound.addInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#addLong(CJ)C" _root_.tricky.TrickyCharCompound.addLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#addOne(C)C" _root_.tricky.TrickyCharCompound.addOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#decr(C)C" _root_.tricky.TrickyCharCompound.decr

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#incAsInt(C)I" _root_.tricky.TrickyCharCompound.incAsInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#incr(C)C" _root_.tricky.TrickyCharCompound.incr

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#mulTwo(C)C" _root_.tricky.TrickyCharCompound.mulTwo

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#postIncValue(C)C" _root_.tricky.TrickyCharCompound.postIncValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#preIncValue(C)C" _root_.tricky.TrickyCharCompound.preIncValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#shiftUpAll([CI)V" _root_.tricky.TrickyCharCompound.shiftUpAll

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#shl1(C)C" _root_.tricky.TrickyCharCompound.shl1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#shr1(C)C" _root_.tricky.TrickyCharCompound.shr1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#subOne(C)C" _root_.tricky.TrickyCharCompound.subOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#sumChars([C)C" _root_.tricky.TrickyCharCompound.sumChars

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyCharCompound#xorMask(CI)C" _root_.tricky.TrickyCharCompound.xorMask

-- tv-method: "tricky.TrickyCharCompound#addInt(CI)C"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem tricky.TrickyCharCompound.addInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#addInt(CI)C" _root_.tricky.TrickyCharCompound.addInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCharCompound#addLong(CJ)C"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2c,op.i2l,op.l2i,op.ladd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyCharCompound.addLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#addLong(CJ)C" _root_.tricky.TrickyCharCompound.addLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCharCompound#addOne(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem tricky.TrickyCharCompound.addOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#addOne(C)C" _root_.tricky.TrickyCharCompound.addOne [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCharCompound#decr(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.isub,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem tricky.TrickyCharCompound.decr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#decr(C)C" _root_.tricky.TrickyCharCompound.decr [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCharCompound#incAsInt(C)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem tricky.TrickyCharCompound.incAsInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#incAsInt(C)I" _root_.tricky.TrickyCharCompound.incAsInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCharCompound#incr(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem tricky.TrickyCharCompound.incr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#incr(C)C" _root_.tricky.TrickyCharCompound.incr [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCharCompound#mulTwo(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.imul,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem tricky.TrickyCharCompound.mulTwo.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#mulTwo(C)C" _root_.tricky.TrickyCharCompound.mulTwo [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCharCompound#postIncValue(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem tricky.TrickyCharCompound.postIncValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#postIncValue(C)C" _root_.tricky.TrickyCharCompound.postIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCharCompound#preIncValue(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem tricky.TrickyCharCompound.preIncValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#preIncValue(C)C" _root_.tricky.TrickyCharCompound.preIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#shiftUpAll([CI)V" _root_.tricky.TrickyCharCompound.shiftUpAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#shiftUpAll([CI)V" _root_.tricky.TrickyCharCompound.shiftUpAll _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyCharCompound#shiftUpAll([CI)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyCharCompound.shiftUpAll.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#shiftUpAll([CI)V" _root_.tricky.TrickyCharCompound.shiftUpAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCharCompound#shl1(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.ishl,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem tricky.TrickyCharCompound.shl1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#shl1(C)C" _root_.tricky.TrickyCharCompound.shl1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCharCompound#shr1(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.ishr,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem tricky.TrickyCharCompound.shr1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#shr1(C)C" _root_.tricky.TrickyCharCompound.shr1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCharCompound#subOne(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.isub,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem tricky.TrickyCharCompound.subOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#subOne(C)C" _root_.tricky.TrickyCharCompound.subOne [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#sumChars([C)C" _root_.tricky.TrickyCharCompound.sumChars _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyCharCompound#sumChars([C)C" _root_.tricky.TrickyCharCompound.sumChars _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyCharCompound#sumChars([C)C"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.icmpge,op.toChar,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem tricky.TrickyCharCompound.sumChars.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#sumChars([C)C" _root_.tricky.TrickyCharCompound.sumChars [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyCharCompound#xorMask(CI)C"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2c,op.ixor,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem tricky.TrickyCharCompound.xorMask.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyCharCompound#xorMask(CI)C" _root_.tricky.TrickyCharCompound.xorMask [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
