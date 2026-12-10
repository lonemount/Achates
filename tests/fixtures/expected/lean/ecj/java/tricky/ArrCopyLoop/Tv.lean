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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#copy([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#copyBackward([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#copyBounded([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#copyBytes([B[B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#copyForward([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#copyLongs([J)[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#copyNarrow([I[B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#copyOf([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#copyWiden([B[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#reverseBytes([B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#reverseChars([C)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#reverseInPlace([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#reverseInto([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#reversed([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrCopyLoop#rotateLeft([I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copy([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyBackward([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyBounded([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyBytes([B[B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyForward([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyLongs([J)[J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyNarrow([I[B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyOf([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyWiden([B[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reverseBytes([B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reverseChars([C)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reverseInPlace([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reverseInto([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reversed([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#rotateLeft([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#copy([I[I)V"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#copy([I[I)V:0" ["tricky.ArrCopyLoop#copy([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0") "tricky.ArrCopyLoop#copy([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#copy([I[I)V") (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#copy([I[I)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#copy([I[I)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#copy([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#copy([I[I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#copy([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0") "tricky.ArrCopyLoop#copy([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copy([I[I)V:0") "tricky.ArrCopyLoop#copy([I[I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#copy([I[I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#copyBackward([II)V"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#copyBackward([II)V:0" ["tricky.ArrCopyLoop#copyBackward([II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0") "tricky.ArrCopyLoop#copyBackward([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#copyBackward([II)V") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#copyBackward([II)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#copyBackward([II)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyBackward([II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyBackward([II)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#copyBackward([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0") "tricky.ArrCopyLoop#copyBackward([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBackward([II)V:0") "tricky.ArrCopyLoop#copyBackward([II)V"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#copyBackward([II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#copyBounded([I[I)V"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0" ["tricky.ArrCopyLoop#copyBounded([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0") "tricky.ArrCopyLoop#copyBounded([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#copyBounded([I[I)V") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#copyBounded([I[I)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#copyBounded([I[I)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyBounded([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyBounded([I[I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#copyBounded([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0") "tricky.ArrCopyLoop#copyBounded([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBounded([I[I)V:0") "tricky.ArrCopyLoop#copyBounded([I[I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#copyBounded([I[I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#copyBytes([B[B)V"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0" ["tricky.ArrCopyLoop#copyBytes([B[B)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0") "tricky.ArrCopyLoop#copyBytes([B[B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#copyBytes([B[B)V") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#copyBytes([B[B)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#copyBytes([B[B)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyBytes([B[B)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyBytes([B[B)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#copyBytes([B[B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0") "tricky.ArrCopyLoop#copyBytes([B[B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyBytes([B[B)V:0") "tricky.ArrCopyLoop#copyBytes([B[B)V"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#copyBytes([B[B)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#copyForward([II)V"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#copyForward([II)V:0" ["tricky.ArrCopyLoop#copyForward([II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0") "tricky.ArrCopyLoop#copyForward([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#copyForward([II)V") (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#copyForward([II)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#copyForward([II)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyForward([II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyForward([II)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#copyForward([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0") "tricky.ArrCopyLoop#copyForward([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyForward([II)V:0") "tricky.ArrCopyLoop#copyForward([II)V"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#copyForward([II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#copyLongs([J)[J"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#copyLongs([J)[J:0" ["tricky.ArrCopyLoop#copyLongs([J)[J"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0") "tricky.ArrCopyLoop#copyLongs([J)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#copyLongs([J)[J") (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#copyLongs([J)[J" (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#copyLongs([J)[J" (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyLongs([J)[J"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyLongs([J)[J"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#copyLongs([J)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0") "tricky.ArrCopyLoop#copyLongs([J)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyLongs([J)[J:0") "tricky.ArrCopyLoop#copyLongs([J)[J"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#copyLongs([J)[J"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#copyNarrow([I[B)V"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0" ["tricky.ArrCopyLoop#copyNarrow([I[B)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0") "tricky.ArrCopyLoop#copyNarrow([I[B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#copyNarrow([I[B)V") (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#copyNarrow([I[B)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#copyNarrow([I[B)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyNarrow([I[B)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyNarrow([I[B)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#copyNarrow([I[B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0") "tricky.ArrCopyLoop#copyNarrow([I[B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyNarrow([I[B)V:0") "tricky.ArrCopyLoop#copyNarrow([I[B)V"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#copyNarrow([I[B)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#copyOf([I)[I"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#copyOf([I)[I:0" ["tricky.ArrCopyLoop#copyOf([I)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0") "tricky.ArrCopyLoop#copyOf([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#copyOf([I)[I") (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#copyOf([I)[I" (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#copyOf([I)[I" (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyOf([I)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyOf([I)[I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#copyOf([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0") "tricky.ArrCopyLoop#copyOf([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyOf([I)[I:0") "tricky.ArrCopyLoop#copyOf([I)[I"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#copyOf([I)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#copyWiden([B[I)V"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0" ["tricky.ArrCopyLoop#copyWiden([B[I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0") "tricky.ArrCopyLoop#copyWiden([B[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#copyWiden([B[I)V") (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#copyWiden([B[I)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#copyWiden([B[I)V" (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyWiden([B[I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#copyWiden([B[I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#copyWiden([B[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0") "tricky.ArrCopyLoop#copyWiden([B[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#copyWiden([B[I)V:0") "tricky.ArrCopyLoop#copyWiden([B[I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#copyWiden([B[I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#reverseBytes([B)V"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#reverseBytes([B)V:0" ["tricky.ArrCopyLoop#reverseBytes([B)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0") "tricky.ArrCopyLoop#reverseBytes([B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#reverseBytes([B)V") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#reverseBytes([B)V" (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#reverseBytes([B)V" (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#reverseBytes([B)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#reverseBytes([B)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#reverseBytes([B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0") "tricky.ArrCopyLoop#reverseBytes([B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseBytes([B)V:0") "tricky.ArrCopyLoop#reverseBytes([B)V"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#reverseBytes([B)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#reverseChars([C)V"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#reverseChars([C)V:0" ["tricky.ArrCopyLoop#reverseChars([C)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0") "tricky.ArrCopyLoop#reverseChars([C)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#reverseChars([C)V") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#reverseChars([C)V" (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#reverseChars([C)V" (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#reverseChars([C)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#reverseChars([C)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#reverseChars([C)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0") "tricky.ArrCopyLoop#reverseChars([C)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseChars([C)V:0") "tricky.ArrCopyLoop#reverseChars([C)V"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#reverseChars([C)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#reverseInPlace([I)V"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0" ["tricky.ArrCopyLoop#reverseInPlace([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0") "tricky.ArrCopyLoop#reverseInPlace([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#reverseInPlace([I)V") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#reverseInPlace([I)V" (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#reverseInPlace([I)V" (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#reverseInPlace([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#reverseInPlace([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#reverseInPlace([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0") "tricky.ArrCopyLoop#reverseInPlace([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInPlace([I)V:0") "tricky.ArrCopyLoop#reverseInPlace([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#reverseInPlace([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#reverseInto([I[I)V"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0" ["tricky.ArrCopyLoop#reverseInto([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0") "tricky.ArrCopyLoop#reverseInto([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#reverseInto([I[I)V") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#reverseInto([I[I)V" (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#reverseInto([I[I)V" (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#reverseInto([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#reverseInto([I[I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#reverseInto([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0") "tricky.ArrCopyLoop#reverseInto([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reverseInto([I[I)V:0") "tricky.ArrCopyLoop#reverseInto([I[I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#reverseInto([I[I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#reversed([I)[I"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#reversed([I)[I:0" ["tricky.ArrCopyLoop#reversed([I)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0") "tricky.ArrCopyLoop#reversed([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#reversed([I)[I") (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0") (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#reversed([I)[I" (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#reversed([I)[I" (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#reversed([I)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#reversed([I)[I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#reversed([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0") "tricky.ArrCopyLoop#reversed([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0") (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#reversed([I)[I:0") "tricky.ArrCopyLoop#reversed([I)[I"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#reversed([I)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrCopyLoop#rotateLeft([I)V"

achates_tv_active_leaf "active:tricky.ArrCopyLoop#rotateLeft([I)V:0" ["tricky.ArrCopyLoop#rotateLeft([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0") "tricky.ArrCopyLoop#rotateLeft([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrCopyLoop#rotateLeft([I)V") (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrCopyLoop#rotateLeft([I)V" (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrCopyLoop#rotateLeft([I)V" (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrCopyLoop#rotateLeft([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrCopyLoop#rotateLeft([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrCopyLoop#rotateLeft([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0") "tricky.ArrCopyLoop#rotateLeft([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0") (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrCopyLoop#rotateLeft([I)V:0") "tricky.ArrCopyLoop#rotateLeft([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrCopyLoop#rotateLeft([I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copy.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.copy.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copy.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyBackward.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.copyBackward.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyBackward.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyBounded.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.copyBounded.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyBounded.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyBytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.copyBytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyBytes.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyForward.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.copyForward.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyForward.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyLongs.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.copyLongs.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyLongs.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyNarrow.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.copyNarrow.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyNarrow.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyOf.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.copyOf.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyOf.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyWiden.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.copyWiden.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.copyWiden.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.reverseBytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.reverseBytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.reverseBytes.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.reverseChars.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.reverseChars.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.reverseChars.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.reverseInPlace.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.reverseInPlace.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.reverseInPlace.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.reverseInto.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.reverseInto.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.reverseInto.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.reversed.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.reversed.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.reversed.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.rotateLeft.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrCopyLoop.rotateLeft.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrCopyLoop.rotateLeft.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#copy([I[I)V" _root_.tricky.ArrCopyLoop.copy

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#copyBackward([II)V" _root_.tricky.ArrCopyLoop.copyBackward

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#copyBounded([I[I)V" _root_.tricky.ArrCopyLoop.copyBounded

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#copyBytes([B[B)V" _root_.tricky.ArrCopyLoop.copyBytes

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#copyForward([II)V" _root_.tricky.ArrCopyLoop.copyForward

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#copyLongs([J)[J" _root_.tricky.ArrCopyLoop.copyLongs

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#copyNarrow([I[B)V" _root_.tricky.ArrCopyLoop.copyNarrow

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#copyOf([I)[I" _root_.tricky.ArrCopyLoop.copyOf

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#copyWiden([B[I)V" _root_.tricky.ArrCopyLoop.copyWiden

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#reverseBytes([B)V" _root_.tricky.ArrCopyLoop.reverseBytes

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#reverseChars([C)V" _root_.tricky.ArrCopyLoop.reverseChars

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#reverseInPlace([I)V" _root_.tricky.ArrCopyLoop.reverseInPlace

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#reverseInto([I[I)V" _root_.tricky.ArrCopyLoop.reverseInto

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#reversed([I)[I" _root_.tricky.ArrCopyLoop.reversed

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrCopyLoop#rotateLeft([I)V" _root_.tricky.ArrCopyLoop.rotateLeft

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copy([I[I)V" _root_.tricky.ArrCopyLoop.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copy([I[I)V" _root_.tricky.ArrCopyLoop.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#copy([I[I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrCopyLoop.copy.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#copy([I[I)V" _root_.tricky.ArrCopyLoop.copy [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyBackward([II)V" _root_.tricky.ArrCopyLoop.copyBackward _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyBackward([II)V" _root_.tricky.ArrCopyLoop.copyBackward _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#copyBackward([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmplt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrCopyLoop.copyBackward.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#copyBackward([II)V" _root_.tricky.ArrCopyLoop.copyBackward [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyBounded([I[I)V" _root_.tricky.ArrCopyLoop.copyBounded _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyBounded([I[I)V" _root_.tricky.ArrCopyLoop.copyBounded _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#copyBounded([I[I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrCopyLoop.copyBounded.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#copyBounded([I[I)V" _root_.tricky.ArrCopyLoop.copyBounded [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyBytes([B[B)V" _root_.tricky.ArrCopyLoop.copyBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyBytes([B[B)V" _root_.tricky.ArrCopyLoop.copyBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#copyBytes([B[B)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrCopyLoop.copyBytes.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#copyBytes([B[B)V" _root_.tricky.ArrCopyLoop.copyBytes [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyForward([II)V" _root_.tricky.ArrCopyLoop.copyForward _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyForward([II)V" _root_.tricky.ArrCopyLoop.copyForward _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#copyForward([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrCopyLoop.copyForward.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#copyForward([II)V" _root_.tricky.ArrCopyLoop.copyForward [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyLongs([J)[J" _root_.tricky.ArrCopyLoop.copyLongs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyLongs([J)[J" _root_.tricky.ArrCopyLoop.copyLongs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#copyLongs([J)[J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.ArrCopyLoop.copyLongs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#copyLongs([J)[J" _root_.tricky.ArrCopyLoop.copyLongs [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyNarrow([I[B)V" _root_.tricky.ArrCopyLoop.copyNarrow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyNarrow([I[B)V" _root_.tricky.ArrCopyLoop.copyNarrow _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#copyNarrow([I[B)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrCopyLoop.copyNarrow.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#copyNarrow([I[B)V" _root_.tricky.ArrCopyLoop.copyNarrow [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyOf([I)[I" _root_.tricky.ArrCopyLoop.copyOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyOf([I)[I" _root_.tricky.ArrCopyLoop.copyOf _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#copyOf([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrCopyLoop.copyOf.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#copyOf([I)[I" _root_.tricky.ArrCopyLoop.copyOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyWiden([B[I)V" _root_.tricky.ArrCopyLoop.copyWiden _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#copyWiden([B[I)V" _root_.tricky.ArrCopyLoop.copyWiden _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#copyWiden([B[I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrCopyLoop.copyWiden.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#copyWiden([B[I)V" _root_.tricky.ArrCopyLoop.copyWiden [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reverseBytes([B)V" _root_.tricky.ArrCopyLoop.reverseBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reverseBytes([B)V" _root_.tricky.ArrCopyLoop.reverseBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#reverseBytes([B)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrCopyLoop.reverseBytes.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#reverseBytes([B)V" _root_.tricky.ArrCopyLoop.reverseBytes [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reverseChars([C)V" _root_.tricky.ArrCopyLoop.reverseChars _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reverseChars([C)V" _root_.tricky.ArrCopyLoop.reverseChars _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#reverseChars([C)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrCopyLoop.reverseChars.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#reverseChars([C)V" _root_.tricky.ArrCopyLoop.reverseChars [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reverseInPlace([I)V" _root_.tricky.ArrCopyLoop.reverseInPlace _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reverseInPlace([I)V" _root_.tricky.ArrCopyLoop.reverseInPlace _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#reverseInPlace([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrCopyLoop.reverseInPlace.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#reverseInPlace([I)V" _root_.tricky.ArrCopyLoop.reverseInPlace [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reverseInto([I[I)V" _root_.tricky.ArrCopyLoop.reverseInto _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reverseInto([I[I)V" _root_.tricky.ArrCopyLoop.reverseInto _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#reverseInto([I[I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrCopyLoop.reverseInto.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#reverseInto([I[I)V" _root_.tricky.ArrCopyLoop.reverseInto [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reversed([I)[I" _root_.tricky.ArrCopyLoop.reversed _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#reversed([I)[I" _root_.tricky.ArrCopyLoop.reversed _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#reversed([I)[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmplt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.ArrCopyLoop.reversed.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#reversed([I)[I" _root_.tricky.ArrCopyLoop.reversed [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#rotateLeft([I)V" _root_.tricky.ArrCopyLoop.rotateLeft _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrCopyLoop#rotateLeft([I)V" _root_.tricky.ArrCopyLoop.rotateLeft _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrCopyLoop#rotateLeft([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrCopyLoop.rotateLeft.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrCopyLoop#rotateLeft([I)V" _root_.tricky.ArrCopyLoop.rotateLeft [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
