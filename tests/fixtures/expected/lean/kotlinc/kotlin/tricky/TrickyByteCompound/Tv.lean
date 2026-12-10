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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#addAll([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#addInt(BI)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#addLong(BJ)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#addOne(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#decr(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#incr(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#mulTwo(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#postIncValue(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#preIncValue(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#shl1(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#shr1(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#subOne(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#sumBytes([B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#ushr1(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#ushrN(BI)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompoundKt#xorMask(BI)B"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#addAll([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#addInt(BI)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#addLong(BJ)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#addOne(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#decr(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#incr(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#mulTwo(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#postIncValue(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#preIncValue(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#shl1(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#shr1(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#subOne(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#sumBytes([B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#ushr1(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#ushrN(BI)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#xorMask(BI)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#addAll([BI)V"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0" ["tricky.TrickyByteCompoundKt#addAll([BI)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0") "tricky.TrickyByteCompoundKt#addAll([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#addAll([BI)V") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#addAll([BI)V" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#addAll([BI)V" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#addAll([BI)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#addAll([BI)V"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#addAll([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0") "tricky.TrickyByteCompoundKt#addAll([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addAll([BI)V:0") "tricky.TrickyByteCompoundKt#addAll([BI)V"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#addAll([BI)V"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#addInt(BI)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0" ["tricky.TrickyByteCompoundKt#addInt(BI)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0") "tricky.TrickyByteCompoundKt#addInt(BI)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#addInt(BI)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#addInt(BI)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#addInt(BI)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#addInt(BI)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#addInt(BI)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#addInt(BI)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0") "tricky.TrickyByteCompoundKt#addInt(BI)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addInt(BI)B:0") "tricky.TrickyByteCompoundKt#addInt(BI)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#addInt(BI)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#addLong(BJ)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0" ["tricky.TrickyByteCompoundKt#addLong(BJ)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0") "tricky.TrickyByteCompoundKt#addLong(BJ)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#addLong(BJ)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#addLong(BJ)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#addLong(BJ)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#addLong(BJ)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#addLong(BJ)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#addLong(BJ)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0") "tricky.TrickyByteCompoundKt#addLong(BJ)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addLong(BJ)B:0") "tricky.TrickyByteCompoundKt#addLong(BJ)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#addLong(BJ)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#addOne(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#addOne(B)B:0" ["tricky.TrickyByteCompoundKt#addOne(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0") "tricky.TrickyByteCompoundKt#addOne(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#addOne(B)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#addOne(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#addOne(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#addOne(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#addOne(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#addOne(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0") "tricky.TrickyByteCompoundKt#addOne(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#addOne(B)B:0") "tricky.TrickyByteCompoundKt#addOne(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#addOne(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#decr(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#decr(B)B:0" ["tricky.TrickyByteCompoundKt#decr(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0") "tricky.TrickyByteCompoundKt#decr(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#decr(B)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#decr(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#decr(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#decr(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#decr(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#decr(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0") "tricky.TrickyByteCompoundKt#decr(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#decr(B)B:0") "tricky.TrickyByteCompoundKt#decr(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#decr(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#incr(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#incr(B)B:0" ["tricky.TrickyByteCompoundKt#incr(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0") "tricky.TrickyByteCompoundKt#incr(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#incr(B)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#incr(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#incr(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#incr(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#incr(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#incr(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0") "tricky.TrickyByteCompoundKt#incr(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#incr(B)B:0") "tricky.TrickyByteCompoundKt#incr(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#incr(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#mulTwo(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0" ["tricky.TrickyByteCompoundKt#mulTwo(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0") "tricky.TrickyByteCompoundKt#mulTwo(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#mulTwo(B)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#mulTwo(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#mulTwo(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#mulTwo(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#mulTwo(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#mulTwo(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0") "tricky.TrickyByteCompoundKt#mulTwo(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#mulTwo(B)B:0") "tricky.TrickyByteCompoundKt#mulTwo(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#mulTwo(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#postIncValue(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0" ["tricky.TrickyByteCompoundKt#postIncValue(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0") "tricky.TrickyByteCompoundKt#postIncValue(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#postIncValue(B)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#postIncValue(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#postIncValue(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#postIncValue(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#postIncValue(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#postIncValue(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0") "tricky.TrickyByteCompoundKt#postIncValue(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#postIncValue(B)B:0") "tricky.TrickyByteCompoundKt#postIncValue(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#postIncValue(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#preIncValue(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0" ["tricky.TrickyByteCompoundKt#preIncValue(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0") "tricky.TrickyByteCompoundKt#preIncValue(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#preIncValue(B)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#preIncValue(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#preIncValue(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#preIncValue(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#preIncValue(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#preIncValue(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0") "tricky.TrickyByteCompoundKt#preIncValue(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#preIncValue(B)B:0") "tricky.TrickyByteCompoundKt#preIncValue(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#preIncValue(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#shl1(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#shl1(B)B:0" ["tricky.TrickyByteCompoundKt#shl1(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0") "tricky.TrickyByteCompoundKt#shl1(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#shl1(B)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#shl1(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#shl1(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#shl1(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#shl1(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#shl1(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0") "tricky.TrickyByteCompoundKt#shl1(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shl1(B)B:0") "tricky.TrickyByteCompoundKt#shl1(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#shl1(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#shr1(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#shr1(B)B:0" ["tricky.TrickyByteCompoundKt#shr1(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0") "tricky.TrickyByteCompoundKt#shr1(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#shr1(B)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#shr1(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#shr1(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#shr1(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#shr1(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#shr1(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0") "tricky.TrickyByteCompoundKt#shr1(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#shr1(B)B:0") "tricky.TrickyByteCompoundKt#shr1(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#shr1(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#subOne(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#subOne(B)B:0" ["tricky.TrickyByteCompoundKt#subOne(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0") "tricky.TrickyByteCompoundKt#subOne(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#subOne(B)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#subOne(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#subOne(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#subOne(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#subOne(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#subOne(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0") "tricky.TrickyByteCompoundKt#subOne(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#subOne(B)B:0") "tricky.TrickyByteCompoundKt#subOne(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#subOne(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#sumBytes([B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0" ["tricky.TrickyByteCompoundKt#sumBytes([B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0") "tricky.TrickyByteCompoundKt#sumBytes([B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#sumBytes([B)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#sumBytes([B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#sumBytes([B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#sumBytes([B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#sumBytes([B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#sumBytes([B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0") "tricky.TrickyByteCompoundKt#sumBytes([B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#sumBytes([B)B:0") "tricky.TrickyByteCompoundKt#sumBytes([B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#sumBytes([B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushr1(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0" ["tricky.TrickyByteCompoundKt#ushr1(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0") "tricky.TrickyByteCompoundKt#ushr1(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushr1(B)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushr1(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushr1(B)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushr1(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushr1(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushr1(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0") "tricky.TrickyByteCompoundKt#ushr1(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushr1(B)B:0") "tricky.TrickyByteCompoundKt#ushr1(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushr1(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushrN(BI)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0" ["tricky.TrickyByteCompoundKt#ushrN(BI)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0") "tricky.TrickyByteCompoundKt#ushrN(BI)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushrN(BI)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushrN(BI)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushrN(BI)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushrN(BI)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushrN(BI)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushrN(BI)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0") "tricky.TrickyByteCompoundKt#ushrN(BI)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#ushrN(BI)B:0") "tricky.TrickyByteCompoundKt#ushrN(BI)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushrN(BI)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompoundKt#xorMask(BI)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0" ["tricky.TrickyByteCompoundKt#xorMask(BI)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0") "tricky.TrickyByteCompoundKt#xorMask(BI)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompoundKt#xorMask(BI)B") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompoundKt#xorMask(BI)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompoundKt#xorMask(BI)B" (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#xorMask(BI)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompoundKt#xorMask(BI)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompoundKt#xorMask(BI)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0") "tricky.TrickyByteCompoundKt#xorMask(BI)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompoundKt#xorMask(BI)B:0") "tricky.TrickyByteCompoundKt#xorMask(BI)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompoundKt#xorMask(BI)B"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyByteCompoundKt.addAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.TrickyByteCompoundKt.addAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyByteCompoundKt.addAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyByteCompoundKt.sumBytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.TrickyByteCompoundKt.sumBytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyByteCompoundKt.sumBytes.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#addAll([BI)V" _root_.tricky.TrickyByteCompoundKt.addAll

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#addInt(BI)B" _root_.tricky.TrickyByteCompoundKt.addInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#addLong(BJ)B" _root_.tricky.TrickyByteCompoundKt.addLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#addOne(B)B" _root_.tricky.TrickyByteCompoundKt.addOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#decr(B)B" _root_.tricky.TrickyByteCompoundKt.decr

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#incr(B)B" _root_.tricky.TrickyByteCompoundKt.incr

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#mulTwo(B)B" _root_.tricky.TrickyByteCompoundKt.mulTwo

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#postIncValue(B)B" _root_.tricky.TrickyByteCompoundKt.postIncValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#preIncValue(B)B" _root_.tricky.TrickyByteCompoundKt.preIncValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#shl1(B)B" _root_.tricky.TrickyByteCompoundKt.shl1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#shr1(B)B" _root_.tricky.TrickyByteCompoundKt.shr1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#subOne(B)B" _root_.tricky.TrickyByteCompoundKt.subOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#sumBytes([B)B" _root_.tricky.TrickyByteCompoundKt.sumBytes

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushr1(B)B" _root_.tricky.TrickyByteCompoundKt.ushr1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushrN(BI)B" _root_.tricky.TrickyByteCompoundKt.ushrN

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompoundKt#xorMask(BI)B" _root_.tricky.TrickyByteCompoundKt.xorMask

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#addAll([BI)V" _root_.tricky.TrickyByteCompoundKt.addAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#addAll([BI)V" _root_.tricky.TrickyByteCompoundKt.addAll _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyByteCompoundKt#addAll([BI)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.addAll.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#addAll([BI)V" _root_.tricky.TrickyByteCompoundKt.addAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#addInt(BI)B"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.addInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#addInt(BI)B" _root_.tricky.TrickyByteCompoundKt.addInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#addLong(BJ)B"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.i2l,op.l2i,op.ladd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.addLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#addLong(BJ)B" _root_.tricky.TrickyByteCompoundKt.addLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#addOne(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.addOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#addOne(B)B" _root_.tricky.TrickyByteCompoundKt.addOne [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#decr(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.decr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#decr(B)B" _root_.tricky.TrickyByteCompoundKt.decr [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#incr(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.incr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#incr(B)B" _root_.tricky.TrickyByteCompoundKt.incr [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#mulTwo(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.imul,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.mulTwo.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#mulTwo(B)B" _root_.tricky.TrickyByteCompoundKt.mulTwo [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#postIncValue(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.postIncValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#postIncValue(B)B" _root_.tricky.TrickyByteCompoundKt.postIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#preIncValue(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.preIncValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#preIncValue(B)B" _root_.tricky.TrickyByteCompoundKt.preIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#shl1(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.ishl,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.shl1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#shl1(B)B" _root_.tricky.TrickyByteCompoundKt.shl1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#shr1(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.ishr,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.shr1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#shr1(B)B" _root_.tricky.TrickyByteCompoundKt.shr1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#subOne(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.isub,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.subOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#subOne(B)B" _root_.tricky.TrickyByteCompoundKt.subOne [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#sumBytes([B)B" _root_.tricky.TrickyByteCompoundKt.sumBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompoundKt#sumBytes([B)B" _root_.tricky.TrickyByteCompoundKt.sumBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyByteCompoundKt#sumBytes([B)B"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,op.toByte,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.sumBytes.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#sumBytes([B)B" _root_.tricky.TrickyByteCompoundKt.sumBytes [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#ushr1(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iushr,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.ushr1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushr1(B)B" _root_.tricky.TrickyByteCompoundKt.ushr1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#ushrN(BI)B"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.iushr,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.ushrN.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#ushrN(BI)B" _root_.tricky.TrickyByteCompoundKt.ushrN [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompoundKt#xorMask(BI)B"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.ixor,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompoundKt.xorMask.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompoundKt#xorMask(BI)B" _root_.tricky.TrickyByteCompoundKt.xorMask [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
