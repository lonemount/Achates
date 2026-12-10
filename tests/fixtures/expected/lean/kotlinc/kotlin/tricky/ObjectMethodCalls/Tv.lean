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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectMethodCalls#addInto([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectMethodCalls#addToCount([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectMethodCalls#len()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectMethodCalls#push(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectMethodCalls#pushPair(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectMethodCalls#put(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectMethodCalls#scaleAll(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectMethodCalls#sumFrom(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectMethodCalls#total()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "tricky.ObjectMethodCalls"

achates_tv_class_position _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_word_vertex _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_word_class_closed _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#addInto([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#addToCount([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#len()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#push(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#pushPair(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#put(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#scaleAll(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#sumFrom(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#total()I"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectMethodCalls#addInto([II)V"

achates_tv_active_leaf "active:tricky.ObjectMethodCalls#addInto([II)V:0" ["tricky.ObjectMethodCalls#addInto([II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0") "tricky.ObjectMethodCalls#addInto([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#addInto([II)V") (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectMethodCalls#addInto([II)V" (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectMethodCalls#addInto([II)V" (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectMethodCalls#addInto([II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectMethodCalls#addInto([II)V"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectMethodCalls#addInto([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0") "tricky.ObjectMethodCalls#addInto([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#addInto([II)V:0") "tricky.ObjectMethodCalls#addInto([II)V"

achates_tv_words _root_.Ir.doc "tricky.ObjectMethodCalls#addInto([II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectMethodCalls#addToCount([II)V"

achates_tv_active_leaf "active:tricky.ObjectMethodCalls#addToCount([II)V:0" ["tricky.ObjectMethodCalls#addToCount([II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0") "tricky.ObjectMethodCalls#addToCount([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#addToCount([II)V") (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectMethodCalls#addToCount([II)V" (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectMethodCalls#addToCount([II)V" (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectMethodCalls#addToCount([II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectMethodCalls#addToCount([II)V"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectMethodCalls#addToCount([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0") "tricky.ObjectMethodCalls#addToCount([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#addToCount([II)V:0") "tricky.ObjectMethodCalls#addToCount([II)V"

achates_tv_words _root_.Ir.doc "tricky.ObjectMethodCalls#addToCount([II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I"

achates_tv_active_leaf "active:tricky.ObjectMethodCalls#at(I)I:0" ["tricky.ObjectMethodCalls#at(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I") (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I" (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I" (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#at(I)I:0") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_words _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectMethodCalls#len()I"

achates_tv_active_leaf "active:tricky.ObjectMethodCalls#len()I:0" ["tricky.ObjectMethodCalls#len()I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0") "tricky.ObjectMethodCalls#len()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#len()I") (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectMethodCalls#len()I" (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectMethodCalls#len()I" (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectMethodCalls#len()I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectMethodCalls#len()I"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectMethodCalls#len()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0") "tricky.ObjectMethodCalls#len()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#len()I:0") "tricky.ObjectMethodCalls#len()I"

achates_tv_words _root_.Ir.doc "tricky.ObjectMethodCalls#len()I"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V" "tricky.ObjectMethodCalls#put(II)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V" "tricky.ObjectMethodCalls#push(I)V" "tricky.ObjectMethodCalls#put(II)V"

achates_tv_active_leaf "active:tricky.ObjectMethodCalls#push(I)V:0" ["tricky.ObjectMethodCalls#push(I)V", "tricky.ObjectMethodCalls#put(II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0") "tricky.ObjectMethodCalls#push(I)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0") "tricky.ObjectMethodCalls#put(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V") (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V") (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V" (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V" (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0") "tricky.ObjectMethodCalls#push(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0") "tricky.ObjectMethodCalls#put(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#push(I)V:0") "tricky.ObjectMethodCalls#push(I)V"

achates_tv_words _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I" "tricky.ObjectMethodCalls#push(I)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I" "tricky.ObjectMethodCalls#pushPair(II)I" "tricky.ObjectMethodCalls#push(I)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I" "tricky.ObjectMethodCalls#total()I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I" "tricky.ObjectMethodCalls#pushPair(II)I" "tricky.ObjectMethodCalls#total()I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I" "tricky.ObjectMethodCalls#push(I)V" "tricky.ObjectMethodCalls#put(II)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectMethodCalls#total()I" "tricky.ObjectMethodCalls#at(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I" "tricky.ObjectMethodCalls#total()I" "tricky.ObjectMethodCalls#at(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectMethodCalls#total()I" "tricky.ObjectMethodCalls#len()I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I" "tricky.ObjectMethodCalls#total()I" "tricky.ObjectMethodCalls#len()I"

achates_tv_active_leaf "active:tricky.ObjectMethodCalls#pushPair(II)I:0" ["tricky.ObjectMethodCalls#at(I)I", "tricky.ObjectMethodCalls#len()I", "tricky.ObjectMethodCalls#push(I)V", "tricky.ObjectMethodCalls#pushPair(II)I", "tricky.ObjectMethodCalls#put(II)V", "tricky.ObjectMethodCalls#total()I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") 2

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") 3

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") 4

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") 5

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") 0 8

achates_tv_order (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#len()I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#push(I)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#pushPair(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#put(II)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#total()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#len()I") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#total()I") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I" (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I" (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectMethodCalls#total()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#len()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#push(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#pushPair(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#put(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#total()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#pushPair(II)I:0") "tricky.ObjectMethodCalls#pushPair(II)I"

achates_tv_words _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V"

achates_tv_active_leaf "active:tricky.ObjectMethodCalls#put(II)V:0" ["tricky.ObjectMethodCalls#put(II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0") "tricky.ObjectMethodCalls#put(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V") (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V" (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V" (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0") "tricky.ObjectMethodCalls#put(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#put(II)V:0") "tricky.ObjectMethodCalls#put(II)V"

achates_tv_words _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V" "tricky.ObjectMethodCalls#at(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V" "tricky.ObjectMethodCalls#scaleAll(I)V" "tricky.ObjectMethodCalls#at(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V" "tricky.ObjectMethodCalls#len()I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V" "tricky.ObjectMethodCalls#scaleAll(I)V" "tricky.ObjectMethodCalls#len()I"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V" "tricky.ObjectMethodCalls#put(II)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V" "tricky.ObjectMethodCalls#scaleAll(I)V" "tricky.ObjectMethodCalls#put(II)V"

achates_tv_active_leaf "active:tricky.ObjectMethodCalls#scaleAll(I)V:0" ["tricky.ObjectMethodCalls#at(I)I", "tricky.ObjectMethodCalls#len()I", "tricky.ObjectMethodCalls#put(II)V", "tricky.ObjectMethodCalls#scaleAll(I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") 2

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") 3

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") 0 4

achates_tv_order (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") "tricky.ObjectMethodCalls#len()I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") "tricky.ObjectMethodCalls#put(II)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") "tricky.ObjectMethodCalls#scaleAll(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#len()I") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V" (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V" (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") "tricky.ObjectMethodCalls#len()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") "tricky.ObjectMethodCalls#put(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") "tricky.ObjectMethodCalls#scaleAll(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#scaleAll(I)V:0") "tricky.ObjectMethodCalls#scaleAll(I)V"

achates_tv_words _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I" "tricky.ObjectMethodCalls#at(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I" "tricky.ObjectMethodCalls#sumFrom(I)I" "tricky.ObjectMethodCalls#at(I)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I" "tricky.ObjectMethodCalls#len()I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I" "tricky.ObjectMethodCalls#sumFrom(I)I" "tricky.ObjectMethodCalls#len()I"

achates_tv_active_leaf "active:tricky.ObjectMethodCalls#sumFrom(I)I:0" ["tricky.ObjectMethodCalls#at(I)I", "tricky.ObjectMethodCalls#len()I", "tricky.ObjectMethodCalls#sumFrom(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") "tricky.ObjectMethodCalls#len()I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") "tricky.ObjectMethodCalls#sumFrom(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#len()I") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I" (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I" (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") "tricky.ObjectMethodCalls#len()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") "tricky.ObjectMethodCalls#sumFrom(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#sumFrom(I)I:0") "tricky.ObjectMethodCalls#sumFrom(I)I"

achates_tv_words _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectMethodCalls#total()I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#total()I" "tricky.ObjectMethodCalls#total()I" "tricky.ObjectMethodCalls#at(I)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectMethodCalls#total()I" "tricky.ObjectMethodCalls#total()I" "tricky.ObjectMethodCalls#len()I"

achates_tv_active_leaf "active:tricky.ObjectMethodCalls#total()I:0" ["tricky.ObjectMethodCalls#at(I)I", "tricky.ObjectMethodCalls#len()I", "tricky.ObjectMethodCalls#total()I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") 0 4

achates_tv_order (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") "tricky.ObjectMethodCalls#len()I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") "tricky.ObjectMethodCalls#total()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#len()I") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectMethodCalls#total()I") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectMethodCalls#total()I" (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectMethodCalls#total()I" (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectMethodCalls#total()I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectMethodCalls#total()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") "tricky.ObjectMethodCalls#at(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") "tricky.ObjectMethodCalls#len()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") "tricky.ObjectMethodCalls#total()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectMethodCalls#total()I:0") "tricky.ObjectMethodCalls#total()I"

achates_tv_words _root_.Ir.doc "tricky.ObjectMethodCalls#total()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_subclass_index _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_class_node_index _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_class_last _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_tree_root _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_class_fields _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_class_names _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_variant_selected _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "tricky.ObjectMethodCalls"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "tricky.ObjectMethodCalls"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "tricky.ObjectMethodCalls"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ObjectMethodCalls.scaleAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ObjectMethodCalls.scaleAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ObjectMethodCalls.scaleAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ObjectMethodCalls.sumFrom "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ObjectMethodCalls.sumFrom
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ObjectMethodCalls.sumFrom
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ObjectMethodCalls.total.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ObjectMethodCalls.total.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ObjectMethodCalls.total.loop0

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method11") _root_.tricky.ObjectMethodCalls.sumFrom "reference"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectMethodCalls#addInto([II)V" _root_.tricky.ObjectMethodCalls.addInto

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectMethodCalls#addToCount([II)V" _root_.tricky.ObjectMethodCalls.addToCount

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I" _root_.tricky.ObjectMethodCalls.«at»

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectMethodCalls#len()I" _root_.tricky.ObjectMethodCalls.len

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V" _root_.tricky.ObjectMethodCalls.push

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I" _root_.tricky.ObjectMethodCalls.pushPair

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V" _root_.tricky.ObjectMethodCalls.put

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V" _root_.tricky.ObjectMethodCalls.scaleAll

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I" _root_.tricky.ObjectMethodCalls.sumFrom

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectMethodCalls#total()I" _root_.tricky.ObjectMethodCalls.total

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#addInto([II)V" _root_.tricky.ObjectMethodCalls.addInto _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#addInto([II)V" _root_.tricky.ObjectMethodCalls.addInto _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectMethodCalls#addInto([II)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.ObjectMethodCalls.addInto.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectMethodCalls#addInto([II)V" _root_.tricky.ObjectMethodCalls.addInto [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#addToCount([II)V" _root_.tricky.ObjectMethodCalls.addToCount _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#addToCount([II)V" _root_.tricky.ObjectMethodCalls.addToCount _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectMethodCalls#addToCount([II)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.ObjectMethodCalls.addToCount.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectMethodCalls#addToCount([II)V" _root_.tricky.ObjectMethodCalls.addToCount [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#at(I)I" _root_.tricky.ObjectMethodCalls.«at» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#at(I)I" _root_.tricky.ObjectMethodCalls.«at» _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectMethodCalls#at(I)I"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem tricky.ObjectMethodCalls.«at».tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectMethodCalls#at(I)I" _root_.tricky.ObjectMethodCalls.«at» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ObjectMethodCalls#countOwn(I)I"
-- tv-kinds: call.exact,call.overlap,expr.load,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls,written-parameter
-- tv-covered: no

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#len()I" _root_.tricky.ObjectMethodCalls.len _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#len()I" _root_.tricky.ObjectMethodCalls.len _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectMethodCalls#len()I"
-- tv-kinds: expr.alen,expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem tricky.ObjectMethodCalls.len.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectMethodCalls#len()I" _root_.tricky.ObjectMethodCalls.len [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#put(II)V" _root_.tricky.ObjectMethodCalls.put _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#put(II)V" _root_.tricky.ObjectMethodCalls.put _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectMethodCalls#put(II)V"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.ObjectMethodCalls.put.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectMethodCalls#put(II)V" _root_.tricky.ObjectMethodCalls.put [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#push(I)V" _root_.tricky.ObjectMethodCalls.push _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#push(I)V" _root_.tricky.ObjectMethodCalls.push _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectMethodCalls#push(I)V"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.ObjectMethodCalls.push.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectMethodCalls#push(I)V" _root_.tricky.ObjectMethodCalls.push [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#total()I" _root_.tricky.ObjectMethodCalls.total _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#total()I" _root_.tricky.ObjectMethodCalls.total _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectMethodCalls#total()I"
-- tv-kinds: call.exact,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem tricky.ObjectMethodCalls.total.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectMethodCalls#total()I" _root_.tricky.ObjectMethodCalls.total [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#pushPair(II)I" _root_.tricky.ObjectMethodCalls.pushPair _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#pushPair(II)I" _root_.tricky.ObjectMethodCalls.pushPair _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectMethodCalls#pushPair(II)I"
-- tv-kinds: call.exact,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.ObjectMethodCalls.pushPair.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectMethodCalls#pushPair(II)I" _root_.tricky.ObjectMethodCalls.pushPair [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#scaleAll(I)V" _root_.tricky.ObjectMethodCalls.scaleAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#scaleAll(I)V" _root_.tricky.ObjectMethodCalls.scaleAll _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectMethodCalls#scaleAll(I)V"
-- tv-kinds: call.exact,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.call,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.ObjectMethodCalls.scaleAll.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectMethodCalls#scaleAll(I)V" _root_.tricky.ObjectMethodCalls.scaleAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#sumFrom(I)I" _root_.tricky.ObjectMethodCalls.sumFrom _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectMethodCalls#sumFrom(I)I" _root_.tricky.ObjectMethodCalls.sumFrom _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectMethodCalls#sumFrom(I)I"
-- tv-kinds: call.exact,call.recursive,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem tricky.ObjectMethodCalls.sumFrom.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectMethodCalls#sumFrom(I)I" _root_.tricky.ObjectMethodCalls.sumFrom [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
