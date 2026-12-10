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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrBubbleSort#isSorted([I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrBubbleSort#sort([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrBubbleSort#sortBySubtraction([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrBubbleSort#sortBytes([B)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrBubbleSort#sortChars([C)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrBubbleSort#sortDescending([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrBubbleSort#sortFlag([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrBubbleSort#sortLongs([J)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ArrBubbleSort#sortSwaps([I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#isSorted([I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sort([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortBySubtraction([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortBytes([B)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortChars([C)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortDescending([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortFlag([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortLongs([J)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortSwaps([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrBubbleSort#isSorted([I)Z"

achates_tv_active_leaf "active:tricky.ArrBubbleSort#isSorted([I)Z:0" ["tricky.ArrBubbleSort#isSorted([I)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0") "tricky.ArrBubbleSort#isSorted([I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrBubbleSort#isSorted([I)Z") (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0") (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrBubbleSort#isSorted([I)Z" (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrBubbleSort#isSorted([I)Z" (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrBubbleSort#isSorted([I)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrBubbleSort#isSorted([I)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ArrBubbleSort#isSorted([I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0") "tricky.ArrBubbleSort#isSorted([I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0") (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#isSorted([I)Z:0") "tricky.ArrBubbleSort#isSorted([I)Z"

achates_tv_words _root_.Ir.doc "tricky.ArrBubbleSort#isSorted([I)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrBubbleSort#sort([I)V"

achates_tv_active_leaf "active:tricky.ArrBubbleSort#sort([I)V:0" ["tricky.ArrBubbleSort#sort([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0") "tricky.ArrBubbleSort#sort([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrBubbleSort#sort([I)V") (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrBubbleSort#sort([I)V" (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrBubbleSort#sort([I)V" (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrBubbleSort#sort([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrBubbleSort#sort([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrBubbleSort#sort([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0") "tricky.ArrBubbleSort#sort([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sort([I)V:0") "tricky.ArrBubbleSort#sort([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrBubbleSort#sort([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrBubbleSort#sortBySubtraction([I)V"

achates_tv_active_leaf "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0" ["tricky.ArrBubbleSort#sortBySubtraction([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0") "tricky.ArrBubbleSort#sortBySubtraction([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrBubbleSort#sortBySubtraction([I)V") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrBubbleSort#sortBySubtraction([I)V" (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrBubbleSort#sortBySubtraction([I)V" (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortBySubtraction([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortBySubtraction([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrBubbleSort#sortBySubtraction([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0") "tricky.ArrBubbleSort#sortBySubtraction([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBySubtraction([I)V:0") "tricky.ArrBubbleSort#sortBySubtraction([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrBubbleSort#sortBySubtraction([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrBubbleSort#sortBytes([B)V"

achates_tv_active_leaf "active:tricky.ArrBubbleSort#sortBytes([B)V:0" ["tricky.ArrBubbleSort#sortBytes([B)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0") "tricky.ArrBubbleSort#sortBytes([B)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrBubbleSort#sortBytes([B)V") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrBubbleSort#sortBytes([B)V" (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrBubbleSort#sortBytes([B)V" (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortBytes([B)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortBytes([B)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrBubbleSort#sortBytes([B)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0") "tricky.ArrBubbleSort#sortBytes([B)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortBytes([B)V:0") "tricky.ArrBubbleSort#sortBytes([B)V"

achates_tv_words _root_.Ir.doc "tricky.ArrBubbleSort#sortBytes([B)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrBubbleSort#sortChars([C)V"

achates_tv_active_leaf "active:tricky.ArrBubbleSort#sortChars([C)V:0" ["tricky.ArrBubbleSort#sortChars([C)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0") "tricky.ArrBubbleSort#sortChars([C)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrBubbleSort#sortChars([C)V") (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrBubbleSort#sortChars([C)V" (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrBubbleSort#sortChars([C)V" (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortChars([C)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortChars([C)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrBubbleSort#sortChars([C)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0") "tricky.ArrBubbleSort#sortChars([C)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortChars([C)V:0") "tricky.ArrBubbleSort#sortChars([C)V"

achates_tv_words _root_.Ir.doc "tricky.ArrBubbleSort#sortChars([C)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrBubbleSort#sortDescending([I)V"

achates_tv_active_leaf "active:tricky.ArrBubbleSort#sortDescending([I)V:0" ["tricky.ArrBubbleSort#sortDescending([I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0") "tricky.ArrBubbleSort#sortDescending([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrBubbleSort#sortDescending([I)V") (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrBubbleSort#sortDescending([I)V" (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrBubbleSort#sortDescending([I)V" (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortDescending([I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortDescending([I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrBubbleSort#sortDescending([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0") "tricky.ArrBubbleSort#sortDescending([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortDescending([I)V:0") "tricky.ArrBubbleSort#sortDescending([I)V"

achates_tv_words _root_.Ir.doc "tricky.ArrBubbleSort#sortDescending([I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrBubbleSort#sortFlag([I)I"

achates_tv_active_leaf "active:tricky.ArrBubbleSort#sortFlag([I)I:0" ["tricky.ArrBubbleSort#sortFlag([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0") "tricky.ArrBubbleSort#sortFlag([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrBubbleSort#sortFlag([I)I") (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrBubbleSort#sortFlag([I)I" (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrBubbleSort#sortFlag([I)I" (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortFlag([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortFlag([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrBubbleSort#sortFlag([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0") "tricky.ArrBubbleSort#sortFlag([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortFlag([I)I:0") "tricky.ArrBubbleSort#sortFlag([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrBubbleSort#sortFlag([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrBubbleSort#sortLongs([J)V"

achates_tv_active_leaf "active:tricky.ArrBubbleSort#sortLongs([J)V:0" ["tricky.ArrBubbleSort#sortLongs([J)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0") "tricky.ArrBubbleSort#sortLongs([J)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrBubbleSort#sortLongs([J)V") (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrBubbleSort#sortLongs([J)V" (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrBubbleSort#sortLongs([J)V" (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortLongs([J)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortLongs([J)V"

achates_tv_route_record _root_.Ir.doc "tricky.ArrBubbleSort#sortLongs([J)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0") "tricky.ArrBubbleSort#sortLongs([J)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortLongs([J)V:0") "tricky.ArrBubbleSort#sortLongs([J)V"

achates_tv_words _root_.Ir.doc "tricky.ArrBubbleSort#sortLongs([J)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ArrBubbleSort#sortSwaps([I)I"

achates_tv_active_leaf "active:tricky.ArrBubbleSort#sortSwaps([I)I:0" ["tricky.ArrBubbleSort#sortSwaps([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0") "tricky.ArrBubbleSort#sortSwaps([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ArrBubbleSort#sortSwaps([I)I") (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ArrBubbleSort#sortSwaps([I)I" (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ArrBubbleSort#sortSwaps([I)I" (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortSwaps([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ArrBubbleSort#sortSwaps([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ArrBubbleSort#sortSwaps([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0") "tricky.ArrBubbleSort#sortSwaps([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0") (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ArrBubbleSort#sortSwaps([I)I:0") "tricky.ArrBubbleSort#sortSwaps([I)I"

achates_tv_words _root_.Ir.doc "tricky.ArrBubbleSort#sortSwaps([I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop1 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.isSorted.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrBubbleSort.isSorted.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.isSorted.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrBubbleSort.sort.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sort.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrBubbleSort.sortBySubtraction.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBySubtraction.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrBubbleSort.sortBytes.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortBytes.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrBubbleSort.sortChars.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortChars.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrBubbleSort.sortDescending.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortDescending.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrBubbleSort.sortFlag.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortFlag.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrBubbleSort.sortLongs.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortLongs.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ArrBubbleSort.sortSwaps.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ArrBubbleSort.sortSwaps.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrBubbleSort#isSorted([I)Z" _root_.tricky.ArrBubbleSort.isSorted

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrBubbleSort#sort([I)V" _root_.tricky.ArrBubbleSort.sort

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrBubbleSort#sortBySubtraction([I)V" _root_.tricky.ArrBubbleSort.sortBySubtraction

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrBubbleSort#sortBytes([B)V" _root_.tricky.ArrBubbleSort.sortBytes

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrBubbleSort#sortChars([C)V" _root_.tricky.ArrBubbleSort.sortChars

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrBubbleSort#sortDescending([I)V" _root_.tricky.ArrBubbleSort.sortDescending

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrBubbleSort#sortFlag([I)I" _root_.tricky.ArrBubbleSort.sortFlag

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrBubbleSort#sortLongs([J)V" _root_.tricky.ArrBubbleSort.sortLongs

achates_tv_scalar_entry _root_.Ir.doc "tricky.ArrBubbleSort#sortSwaps([I)I" _root_.tricky.ArrBubbleSort.sortSwaps

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#isSorted([I)Z" _root_.tricky.ArrBubbleSort.isSorted _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#isSorted([I)Z" _root_.tricky.ArrBubbleSort.isSorted _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrBubbleSort#isSorted([I)Z"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpge,op.icmpgt,op.isub,op.toBool,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem tricky.ArrBubbleSort.isSorted.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrBubbleSort#isSorted([I)Z" _root_.tricky.ArrBubbleSort.isSorted [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sort([I)V" _root_.tricky.ArrBubbleSort.sort _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sort([I)V" _root_.tricky.ArrBubbleSort.sort _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrBubbleSort#sort([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrBubbleSort.sort.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrBubbleSort#sort([I)V" _root_.tricky.ArrBubbleSort.sort [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortBySubtraction([I)V" _root_.tricky.ArrBubbleSort.sortBySubtraction _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortBySubtraction([I)V" _root_.tricky.ArrBubbleSort.sortBySubtraction _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrBubbleSort#sortBySubtraction([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrBubbleSort.sortBySubtraction.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrBubbleSort#sortBySubtraction([I)V" _root_.tricky.ArrBubbleSort.sortBySubtraction [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortBytes([B)V" _root_.tricky.ArrBubbleSort.sortBytes _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortBytes([B)V" _root_.tricky.ArrBubbleSort.sortBytes _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrBubbleSort#sortBytes([B)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrBubbleSort.sortBytes.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrBubbleSort#sortBytes([B)V" _root_.tricky.ArrBubbleSort.sortBytes [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortChars([C)V" _root_.tricky.ArrBubbleSort.sortChars _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortChars([C)V" _root_.tricky.ArrBubbleSort.sortChars _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrBubbleSort#sortChars([C)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrBubbleSort.sortChars.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrBubbleSort#sortChars([C)V" _root_.tricky.ArrBubbleSort.sortChars [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortDescending([I)V" _root_.tricky.ArrBubbleSort.sortDescending _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortDescending([I)V" _root_.tricky.ArrBubbleSort.sortDescending _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrBubbleSort#sortDescending([I)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrBubbleSort.sortDescending.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrBubbleSort#sortDescending([I)V" _root_.tricky.ArrBubbleSort.sortDescending [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortFlag([I)I" _root_.tricky.ArrBubbleSort.sortFlag _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortFlag([I)I" _root_.tricky.ArrBubbleSort.sortFlag _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrBubbleSort#sortFlag([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.continue,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrBubbleSort.sortFlag.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrBubbleSort#sortFlag([I)I" _root_.tricky.ArrBubbleSort.sortFlag [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortLongs([J)V" _root_.tricky.ArrBubbleSort.sortLongs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortLongs([J)V" _root_.tricky.ArrBubbleSort.sortLongs _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrBubbleSort#sortLongs([J)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.isub,op.lcmp,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrBubbleSort.sortLongs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrBubbleSort#sortLongs([J)V" _root_.tricky.ArrBubbleSort.sortLongs [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortSwaps([I)I" _root_.tricky.ArrBubbleSort.sortSwaps _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ArrBubbleSort#sortSwaps([I)I" _root_.tricky.ArrBubbleSort.sortSwaps _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ArrBubbleSort#sortSwaps([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem tricky.ArrBubbleSort.sortSwaps.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ArrBubbleSort#sortSwaps([I)I" _root_.tricky.ArrBubbleSort.sortSwaps [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
