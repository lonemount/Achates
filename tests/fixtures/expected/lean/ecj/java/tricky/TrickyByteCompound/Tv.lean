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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#addAll([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#addInt(BI)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#addLong(BJ)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#addOne(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#decr(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#incr(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#mulTwo(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#postIncValue(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#preIncValue(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#shl1(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#shr1(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#subOne(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#sumBytes([B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#ushr1(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#ushrN(BI)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TrickyByteCompound#xorMask(BI)B"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#addAll([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#addInt(BI)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#addLong(BJ)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#addOne(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#decr(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#incr(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#mulTwo(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#postIncValue(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#preIncValue(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#shl1(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#shr1(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#subOne(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#sumBytes([B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#ushr1(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#ushrN(BI)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#xorMask(BI)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#addAll([BI)V"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#addAll([BI)V:0" ["tricky.TrickyByteCompound#addAll([BI)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0") "tricky.TrickyByteCompound#addAll([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#addAll([BI)V") (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0") (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#addAll([BI)V" (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#addAll([BI)V" (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#addAll([BI)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#addAll([BI)V"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#addAll([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0") "tricky.TrickyByteCompound#addAll([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0") (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addAll([BI)V:0") "tricky.TrickyByteCompound#addAll([BI)V"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#addAll([BI)V"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#addInt(BI)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#addInt(BI)B:0" ["tricky.TrickyByteCompound#addInt(BI)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0") "tricky.TrickyByteCompound#addInt(BI)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#addInt(BI)B") (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#addInt(BI)B" (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#addInt(BI)B" (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#addInt(BI)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#addInt(BI)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#addInt(BI)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0") "tricky.TrickyByteCompound#addInt(BI)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addInt(BI)B:0") "tricky.TrickyByteCompound#addInt(BI)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#addInt(BI)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#addLong(BJ)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#addLong(BJ)B:0" ["tricky.TrickyByteCompound#addLong(BJ)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0") "tricky.TrickyByteCompound#addLong(BJ)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#addLong(BJ)B") (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#addLong(BJ)B" (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#addLong(BJ)B" (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#addLong(BJ)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#addLong(BJ)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#addLong(BJ)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0") "tricky.TrickyByteCompound#addLong(BJ)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addLong(BJ)B:0") "tricky.TrickyByteCompound#addLong(BJ)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#addLong(BJ)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#addOne(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#addOne(B)B:0" ["tricky.TrickyByteCompound#addOne(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0") "tricky.TrickyByteCompound#addOne(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#addOne(B)B") (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#addOne(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#addOne(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#addOne(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#addOne(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#addOne(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0") "tricky.TrickyByteCompound#addOne(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#addOne(B)B:0") "tricky.TrickyByteCompound#addOne(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#addOne(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#decr(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#decr(B)B:0" ["tricky.TrickyByteCompound#decr(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0") "tricky.TrickyByteCompound#decr(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#decr(B)B") (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#decr(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#decr(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#decr(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#decr(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#decr(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0") "tricky.TrickyByteCompound#decr(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#decr(B)B:0") "tricky.TrickyByteCompound#decr(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#decr(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#incr(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#incr(B)B:0" ["tricky.TrickyByteCompound#incr(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0") "tricky.TrickyByteCompound#incr(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#incr(B)B") (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#incr(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#incr(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#incr(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#incr(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#incr(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0") "tricky.TrickyByteCompound#incr(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#incr(B)B:0") "tricky.TrickyByteCompound#incr(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#incr(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#mulTwo(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#mulTwo(B)B:0" ["tricky.TrickyByteCompound#mulTwo(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0") "tricky.TrickyByteCompound#mulTwo(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#mulTwo(B)B") (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#mulTwo(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#mulTwo(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#mulTwo(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#mulTwo(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#mulTwo(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0") "tricky.TrickyByteCompound#mulTwo(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#mulTwo(B)B:0") "tricky.TrickyByteCompound#mulTwo(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#mulTwo(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#postIncValue(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#postIncValue(B)B:0" ["tricky.TrickyByteCompound#postIncValue(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0") "tricky.TrickyByteCompound#postIncValue(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#postIncValue(B)B") (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#postIncValue(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#postIncValue(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#postIncValue(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#postIncValue(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#postIncValue(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0") "tricky.TrickyByteCompound#postIncValue(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#postIncValue(B)B:0") "tricky.TrickyByteCompound#postIncValue(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#postIncValue(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#preIncValue(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#preIncValue(B)B:0" ["tricky.TrickyByteCompound#preIncValue(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0") "tricky.TrickyByteCompound#preIncValue(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#preIncValue(B)B") (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#preIncValue(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#preIncValue(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#preIncValue(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#preIncValue(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#preIncValue(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0") "tricky.TrickyByteCompound#preIncValue(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#preIncValue(B)B:0") "tricky.TrickyByteCompound#preIncValue(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#preIncValue(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#shl1(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#shl1(B)B:0" ["tricky.TrickyByteCompound#shl1(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0") "tricky.TrickyByteCompound#shl1(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#shl1(B)B") (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#shl1(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#shl1(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#shl1(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#shl1(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#shl1(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0") "tricky.TrickyByteCompound#shl1(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#shl1(B)B:0") "tricky.TrickyByteCompound#shl1(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#shl1(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#shr1(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#shr1(B)B:0" ["tricky.TrickyByteCompound#shr1(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0") "tricky.TrickyByteCompound#shr1(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#shr1(B)B") (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#shr1(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#shr1(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#shr1(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#shr1(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#shr1(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0") "tricky.TrickyByteCompound#shr1(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#shr1(B)B:0") "tricky.TrickyByteCompound#shr1(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#shr1(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#subOne(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#subOne(B)B:0" ["tricky.TrickyByteCompound#subOne(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0") "tricky.TrickyByteCompound#subOne(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#subOne(B)B") (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#subOne(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#subOne(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#subOne(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#subOne(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#subOne(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0") "tricky.TrickyByteCompound#subOne(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#subOne(B)B:0") "tricky.TrickyByteCompound#subOne(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#subOne(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#sumBytes([B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#sumBytes([B)B:0" ["tricky.TrickyByteCompound#sumBytes([B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0") "tricky.TrickyByteCompound#sumBytes([B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#sumBytes([B)B") (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#sumBytes([B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#sumBytes([B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#sumBytes([B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#sumBytes([B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#sumBytes([B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0") "tricky.TrickyByteCompound#sumBytes([B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#sumBytes([B)B:0") "tricky.TrickyByteCompound#sumBytes([B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#sumBytes([B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#ushr1(B)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#ushr1(B)B:0" ["tricky.TrickyByteCompound#ushr1(B)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0") "tricky.TrickyByteCompound#ushr1(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#ushr1(B)B") (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#ushr1(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#ushr1(B)B" (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#ushr1(B)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#ushr1(B)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#ushr1(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0") "tricky.TrickyByteCompound#ushr1(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#ushr1(B)B:0") "tricky.TrickyByteCompound#ushr1(B)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#ushr1(B)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#ushrN(BI)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#ushrN(BI)B:0" ["tricky.TrickyByteCompound#ushrN(BI)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0") "tricky.TrickyByteCompound#ushrN(BI)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#ushrN(BI)B") (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#ushrN(BI)B" (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#ushrN(BI)B" (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#ushrN(BI)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#ushrN(BI)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#ushrN(BI)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0") "tricky.TrickyByteCompound#ushrN(BI)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#ushrN(BI)B:0") "tricky.TrickyByteCompound#ushrN(BI)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#ushrN(BI)B"

achates_tv_activation_root _root_.Ir.doc "tricky.TrickyByteCompound#xorMask(BI)B"

achates_tv_active_leaf "active:tricky.TrickyByteCompound#xorMask(BI)B:0" ["tricky.TrickyByteCompound#xorMask(BI)B"]

achates_tv_order_key (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0") "tricky.TrickyByteCompound#xorMask(BI)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TrickyByteCompound#xorMask(BI)B") (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TrickyByteCompound#xorMask(BI)B" (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TrickyByteCompound#xorMask(BI)B" (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0")

achates_tv_reads _root_.Ir.doc "tricky.TrickyByteCompound#xorMask(BI)B"

achates_tv_empty_reads _root_.Ir.doc "tricky.TrickyByteCompound#xorMask(BI)B"

achates_tv_route_record _root_.Ir.doc "tricky.TrickyByteCompound#xorMask(BI)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0") "tricky.TrickyByteCompound#xorMask(BI)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0") (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TrickyByteCompound#xorMask(BI)B:0") "tricky.TrickyByteCompound#xorMask(BI)B"

achates_tv_words _root_.Ir.doc "tricky.TrickyByteCompound#xorMask(BI)B"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyByteCompound.addAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.TrickyByteCompound.addAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyByteCompound.addAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyByteCompound.sumBytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.TrickyByteCompound.sumBytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TrickyByteCompound.sumBytes.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#addAll([BI)V" _root_.tricky.TrickyByteCompound.addAll

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#addInt(BI)B" _root_.tricky.TrickyByteCompound.addInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#addLong(BJ)B" _root_.tricky.TrickyByteCompound.addLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#addOne(B)B" _root_.tricky.TrickyByteCompound.addOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#decr(B)B" _root_.tricky.TrickyByteCompound.decr

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#incr(B)B" _root_.tricky.TrickyByteCompound.incr

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#mulTwo(B)B" _root_.tricky.TrickyByteCompound.mulTwo

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#postIncValue(B)B" _root_.tricky.TrickyByteCompound.postIncValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#preIncValue(B)B" _root_.tricky.TrickyByteCompound.preIncValue

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#shl1(B)B" _root_.tricky.TrickyByteCompound.shl1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#shr1(B)B" _root_.tricky.TrickyByteCompound.shr1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#subOne(B)B" _root_.tricky.TrickyByteCompound.subOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#sumBytes([B)B" _root_.tricky.TrickyByteCompound.sumBytes

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#ushr1(B)B" _root_.tricky.TrickyByteCompound.ushr1

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#ushrN(BI)B" _root_.tricky.TrickyByteCompound.ushrN

achates_tv_scalar_entry _root_.Ir.doc "tricky.TrickyByteCompound#xorMask(BI)B" _root_.tricky.TrickyByteCompound.xorMask

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#addAll([BI)V" _root_.tricky.TrickyByteCompound.addAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#addAll([BI)V" _root_.tricky.TrickyByteCompound.addAll _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyByteCompound#addAll([BI)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.TrickyByteCompound.addAll.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#addAll([BI)V" _root_.tricky.TrickyByteCompound.addAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#addInt(BI)B"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.addInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#addInt(BI)B" _root_.tricky.TrickyByteCompound.addInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#addLong(BJ)B"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.i2l,op.l2i,op.ladd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I,type.J
-- tv-covered: yes
theorem tricky.TrickyByteCompound.addLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#addLong(BJ)B" _root_.tricky.TrickyByteCompound.addLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#addOne(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.addOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#addOne(B)B" _root_.tricky.TrickyByteCompound.addOne [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#decr(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.isub,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.decr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#decr(B)B" _root_.tricky.TrickyByteCompound.decr [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#incr(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.incr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#incr(B)B" _root_.tricky.TrickyByteCompound.incr [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#mulTwo(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.imul,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.mulTwo.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#mulTwo(B)B" _root_.tricky.TrickyByteCompound.mulTwo [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#postIncValue(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.postIncValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#postIncValue(B)B" _root_.tricky.TrickyByteCompound.postIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#preIncValue(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.preIncValue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#preIncValue(B)B" _root_.tricky.TrickyByteCompound.preIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#shl1(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.ishl,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.shl1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#shl1(B)B" _root_.tricky.TrickyByteCompound.shl1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#shr1(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.ishr,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.shr1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#shr1(B)B" _root_.tricky.TrickyByteCompound.shr1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#subOne(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.isub,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.subOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#subOne(B)B" _root_.tricky.TrickyByteCompound.subOne [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#sumBytes([B)B" _root_.tricky.TrickyByteCompound.sumBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TrickyByteCompound#sumBytes([B)B" _root_.tricky.TrickyByteCompound.sumBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.TrickyByteCompound#sumBytes([B)B"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,op.toByte,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem tricky.TrickyByteCompound.sumBytes.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#sumBytes([B)B" _root_.tricky.TrickyByteCompound.sumBytes [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#ushr1(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iushr,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.ushr1.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#ushr1(B)B" _root_.tricky.TrickyByteCompound.ushr1 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#ushrN(BI)B"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.iushr,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.ushrN.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#ushrN(BI)B" _root_.tricky.TrickyByteCompound.ushrN [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TrickyByteCompound#xorMask(BI)B"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2b,op.ixor,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem tricky.TrickyByteCompound.xorMask.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TrickyByteCompound#xorMask(BI)B" _root_.tricky.TrickyByteCompound.xorMask [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
