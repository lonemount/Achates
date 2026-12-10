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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nulls#joinOne(Z[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nulls#joinTwoNull(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nulls#lenNull()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nulls#loopNull(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nulls#mixedSlot(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nulls#nullIndex([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nulls#nullThenArr(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nulls#objNull()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nulls#paramNull([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nulls#reuseName(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nulls#storeNull(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nulls#twoNull(Z)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#joinOne(Z[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#joinTwoNull(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#lenNull()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#loopNull(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#mixedSlot(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#nullIndex([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#nullThenArr(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#objNull()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#paramNull([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#reuseName(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#storeNull(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#twoNull(Z)I"

achates_tv_activation_root _root_.Ir.doc "review.Nulls#joinOne(Z[I)I"

achates_tv_active_leaf "active:review.Nulls#joinOne(Z[I)I:0" ["review.Nulls#joinOne(Z[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0") "review.Nulls#joinOne(Z[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nulls#joinOne(Z[I)I") (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0") (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nulls#joinOne(Z[I)I" (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nulls#joinOne(Z[I)I" (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Nulls#joinOne(Z[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nulls#joinOne(Z[I)I"

achates_tv_route_record _root_.Ir.doc "review.Nulls#joinOne(Z[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0") "review.Nulls#joinOne(Z[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0") (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#joinOne(Z[I)I:0") "review.Nulls#joinOne(Z[I)I"

achates_tv_words _root_.Ir.doc "review.Nulls#joinOne(Z[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Nulls#joinTwoNull(Z)I"

achates_tv_active_leaf "active:review.Nulls#joinTwoNull(Z)I:0" ["review.Nulls#joinTwoNull(Z)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0") "review.Nulls#joinTwoNull(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nulls#joinTwoNull(Z)I") (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0") (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nulls#joinTwoNull(Z)I" (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nulls#joinTwoNull(Z)I" (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0")

achates_tv_reads _root_.Ir.doc "review.Nulls#joinTwoNull(Z)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nulls#joinTwoNull(Z)I"

achates_tv_route_record _root_.Ir.doc "review.Nulls#joinTwoNull(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0") "review.Nulls#joinTwoNull(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0") (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#joinTwoNull(Z)I:0") "review.Nulls#joinTwoNull(Z)I"

achates_tv_words _root_.Ir.doc "review.Nulls#joinTwoNull(Z)I"

achates_tv_activation_root _root_.Ir.doc "review.Nulls#lenNull()I"

achates_tv_active_leaf "active:review.Nulls#lenNull()I:0" ["review.Nulls#lenNull()I"]

achates_tv_order_key (achates_tv_active% "active:review.Nulls#lenNull()I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nulls#lenNull()I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nulls#lenNull()I:0") "review.Nulls#lenNull()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nulls#lenNull()I") (achates_tv_active% "active:review.Nulls#lenNull()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#lenNull()I:0") (achates_tv_active% "active:review.Nulls#lenNull()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#lenNull()I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nulls#lenNull()I" (achates_tv_active% "active:review.Nulls#lenNull()I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nulls#lenNull()I" (achates_tv_active% "active:review.Nulls#lenNull()I:0")

achates_tv_reads _root_.Ir.doc "review.Nulls#lenNull()I"

achates_tv_empty_reads _root_.Ir.doc "review.Nulls#lenNull()I"

achates_tv_route_record _root_.Ir.doc "review.Nulls#lenNull()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#lenNull()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#lenNull()I:0") "review.Nulls#lenNull()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#lenNull()I:0") (achates_tv_active% "active:review.Nulls#lenNull()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#lenNull()I:0") "review.Nulls#lenNull()I"

achates_tv_words _root_.Ir.doc "review.Nulls#lenNull()I"

achates_tv_activation_root _root_.Ir.doc "review.Nulls#loopNull(I)I"

achates_tv_active_leaf "active:review.Nulls#loopNull(I)I:0" ["review.Nulls#loopNull(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nulls#loopNull(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nulls#loopNull(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nulls#loopNull(I)I:0") "review.Nulls#loopNull(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nulls#loopNull(I)I") (achates_tv_active% "active:review.Nulls#loopNull(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#loopNull(I)I:0") (achates_tv_active% "active:review.Nulls#loopNull(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#loopNull(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nulls#loopNull(I)I" (achates_tv_active% "active:review.Nulls#loopNull(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nulls#loopNull(I)I" (achates_tv_active% "active:review.Nulls#loopNull(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Nulls#loopNull(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nulls#loopNull(I)I"

achates_tv_route_record _root_.Ir.doc "review.Nulls#loopNull(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#loopNull(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#loopNull(I)I:0") "review.Nulls#loopNull(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#loopNull(I)I:0") (achates_tv_active% "active:review.Nulls#loopNull(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#loopNull(I)I:0") "review.Nulls#loopNull(I)I"

achates_tv_words _root_.Ir.doc "review.Nulls#loopNull(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Nulls#mixedSlot(I)I"

achates_tv_active_leaf "active:review.Nulls#mixedSlot(I)I:0" ["review.Nulls#mixedSlot(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0") "review.Nulls#mixedSlot(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nulls#mixedSlot(I)I") (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0") (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nulls#mixedSlot(I)I" (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nulls#mixedSlot(I)I" (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Nulls#mixedSlot(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nulls#mixedSlot(I)I"

achates_tv_route_record _root_.Ir.doc "review.Nulls#mixedSlot(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0") "review.Nulls#mixedSlot(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0") (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#mixedSlot(I)I:0") "review.Nulls#mixedSlot(I)I"

achates_tv_words _root_.Ir.doc "review.Nulls#mixedSlot(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Nulls#nullIndex([[II)I"

achates_tv_active_leaf "active:review.Nulls#nullIndex([[II)I:0" ["review.Nulls#nullIndex([[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0") "review.Nulls#nullIndex([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nulls#nullIndex([[II)I") (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0") (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nulls#nullIndex([[II)I" (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nulls#nullIndex([[II)I" (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Nulls#nullIndex([[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nulls#nullIndex([[II)I"

achates_tv_route_record _root_.Ir.doc "review.Nulls#nullIndex([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0") "review.Nulls#nullIndex([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0") (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#nullIndex([[II)I:0") "review.Nulls#nullIndex([[II)I"

achates_tv_words _root_.Ir.doc "review.Nulls#nullIndex([[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Nulls#nullThenArr(I)I"

achates_tv_active_leaf "active:review.Nulls#nullThenArr(I)I:0" ["review.Nulls#nullThenArr(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0") "review.Nulls#nullThenArr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nulls#nullThenArr(I)I") (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0") (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nulls#nullThenArr(I)I" (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nulls#nullThenArr(I)I" (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Nulls#nullThenArr(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nulls#nullThenArr(I)I"

achates_tv_route_record _root_.Ir.doc "review.Nulls#nullThenArr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0") "review.Nulls#nullThenArr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0") (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#nullThenArr(I)I:0") "review.Nulls#nullThenArr(I)I"

achates_tv_words _root_.Ir.doc "review.Nulls#nullThenArr(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Nulls#objNull()I"

achates_tv_active_leaf "active:review.Nulls#objNull()I:0" ["review.Nulls#objNull()I"]

achates_tv_order_key (achates_tv_active% "active:review.Nulls#objNull()I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nulls#objNull()I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nulls#objNull()I:0") "review.Nulls#objNull()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nulls#objNull()I") (achates_tv_active% "active:review.Nulls#objNull()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#objNull()I:0") (achates_tv_active% "active:review.Nulls#objNull()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#objNull()I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nulls#objNull()I" (achates_tv_active% "active:review.Nulls#objNull()I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nulls#objNull()I" (achates_tv_active% "active:review.Nulls#objNull()I:0")

achates_tv_reads _root_.Ir.doc "review.Nulls#objNull()I"

achates_tv_empty_reads _root_.Ir.doc "review.Nulls#objNull()I"

achates_tv_route_record _root_.Ir.doc "review.Nulls#objNull()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#objNull()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#objNull()I:0") "review.Nulls#objNull()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#objNull()I:0") (achates_tv_active% "active:review.Nulls#objNull()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#objNull()I:0") "review.Nulls#objNull()I"

achates_tv_words _root_.Ir.doc "review.Nulls#objNull()I"

achates_tv_activation_root _root_.Ir.doc "review.Nulls#paramNull([I)I"

achates_tv_active_leaf "active:review.Nulls#paramNull([I)I:0" ["review.Nulls#paramNull([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nulls#paramNull([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nulls#paramNull([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nulls#paramNull([I)I:0") "review.Nulls#paramNull([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nulls#paramNull([I)I") (achates_tv_active% "active:review.Nulls#paramNull([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#paramNull([I)I:0") (achates_tv_active% "active:review.Nulls#paramNull([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#paramNull([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nulls#paramNull([I)I" (achates_tv_active% "active:review.Nulls#paramNull([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nulls#paramNull([I)I" (achates_tv_active% "active:review.Nulls#paramNull([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Nulls#paramNull([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nulls#paramNull([I)I"

achates_tv_route_record _root_.Ir.doc "review.Nulls#paramNull([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#paramNull([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#paramNull([I)I:0") "review.Nulls#paramNull([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#paramNull([I)I:0") (achates_tv_active% "active:review.Nulls#paramNull([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#paramNull([I)I:0") "review.Nulls#paramNull([I)I"

achates_tv_words _root_.Ir.doc "review.Nulls#paramNull([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Nulls#reuseName(I)I"

achates_tv_active_leaf "active:review.Nulls#reuseName(I)I:0" ["review.Nulls#reuseName(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nulls#reuseName(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nulls#reuseName(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nulls#reuseName(I)I:0") "review.Nulls#reuseName(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nulls#reuseName(I)I") (achates_tv_active% "active:review.Nulls#reuseName(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#reuseName(I)I:0") (achates_tv_active% "active:review.Nulls#reuseName(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#reuseName(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nulls#reuseName(I)I" (achates_tv_active% "active:review.Nulls#reuseName(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nulls#reuseName(I)I" (achates_tv_active% "active:review.Nulls#reuseName(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Nulls#reuseName(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nulls#reuseName(I)I"

achates_tv_route_record _root_.Ir.doc "review.Nulls#reuseName(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#reuseName(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#reuseName(I)I:0") "review.Nulls#reuseName(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#reuseName(I)I:0") (achates_tv_active% "active:review.Nulls#reuseName(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#reuseName(I)I:0") "review.Nulls#reuseName(I)I"

achates_tv_words _root_.Ir.doc "review.Nulls#reuseName(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Nulls#storeNull(I)V"

achates_tv_active_leaf "active:review.Nulls#storeNull(I)V:0" ["review.Nulls#storeNull(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Nulls#storeNull(I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Nulls#storeNull(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nulls#storeNull(I)V:0") "review.Nulls#storeNull(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nulls#storeNull(I)V") (achates_tv_active% "active:review.Nulls#storeNull(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#storeNull(I)V:0") (achates_tv_active% "active:review.Nulls#storeNull(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#storeNull(I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Nulls#storeNull(I)V" (achates_tv_active% "active:review.Nulls#storeNull(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nulls#storeNull(I)V" (achates_tv_active% "active:review.Nulls#storeNull(I)V:0")

achates_tv_reads _root_.Ir.doc "review.Nulls#storeNull(I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Nulls#storeNull(I)V"

achates_tv_route_record _root_.Ir.doc "review.Nulls#storeNull(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#storeNull(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#storeNull(I)V:0") "review.Nulls#storeNull(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#storeNull(I)V:0") (achates_tv_active% "active:review.Nulls#storeNull(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#storeNull(I)V:0") "review.Nulls#storeNull(I)V"

achates_tv_words _root_.Ir.doc "review.Nulls#storeNull(I)V"

achates_tv_activation_root _root_.Ir.doc "review.Nulls#twoNull(Z)I"

achates_tv_active_leaf "active:review.Nulls#twoNull(Z)I:0" ["review.Nulls#twoNull(Z)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0") "review.Nulls#twoNull(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nulls#twoNull(Z)I") (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0") (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nulls#twoNull(Z)I" (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nulls#twoNull(Z)I" (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0")

achates_tv_reads _root_.Ir.doc "review.Nulls#twoNull(Z)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nulls#twoNull(Z)I"

achates_tv_route_record _root_.Ir.doc "review.Nulls#twoNull(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0") "review.Nulls#twoNull(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0") (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nulls#twoNull(Z)I:0") "review.Nulls#twoNull(Z)I"

achates_tv_words _root_.Ir.doc "review.Nulls#twoNull(Z)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nulls.loopNull.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Nulls#joinOne(Z[I)I" _root_.review.Nulls.joinOne

achates_tv_scalar_entry _root_.Ir.doc "review.Nulls#joinTwoNull(Z)I" _root_.review.Nulls.joinTwoNull

achates_tv_scalar_entry _root_.Ir.doc "review.Nulls#lenNull()I" _root_.review.Nulls.lenNull

achates_tv_scalar_entry _root_.Ir.doc "review.Nulls#loopNull(I)I" _root_.review.Nulls.loopNull

achates_tv_scalar_entry _root_.Ir.doc "review.Nulls#mixedSlot(I)I" _root_.review.Nulls.mixedSlot

achates_tv_scalar_entry _root_.Ir.doc "review.Nulls#nullIndex([[II)I" _root_.review.Nulls.nullIndex

achates_tv_scalar_entry _root_.Ir.doc "review.Nulls#nullThenArr(I)I" _root_.review.Nulls.nullThenArr

achates_tv_scalar_entry _root_.Ir.doc "review.Nulls#objNull()I" _root_.review.Nulls.objNull

achates_tv_scalar_entry _root_.Ir.doc "review.Nulls#paramNull([I)I" _root_.review.Nulls.paramNull

achates_tv_scalar_entry _root_.Ir.doc "review.Nulls#reuseName(I)I" _root_.review.Nulls.reuseName

achates_tv_scalar_entry _root_.Ir.doc "review.Nulls#storeNull(I)V" _root_.review.Nulls.storeNull

achates_tv_scalar_entry _root_.Ir.doc "review.Nulls#twoNull(Z)I" _root_.review.Nulls.twoNull

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#joinOne(Z[I)I" _root_.review.Nulls.joinOne _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#joinOne(Z[I)I" _root_.review.Nulls.joinOne _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Nulls#joinOne(Z[I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.const,expr.conv,expr.load,op.icmpeq,op.notnull,op.ofBool,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem review.Nulls.joinOne.tv : _root_.Sem.tv _root_.Ir.doc "review.Nulls#joinOne(Z[I)I" _root_.review.Nulls.joinOne [] [(.nonnull 1), (.unshared 1), (.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#joinTwoNull(Z)I" _root_.review.Nulls.joinTwoNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#joinTwoNull(Z)I" _root_.review.Nulls.joinTwoNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Nulls#joinTwoNull(Z)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.conv,expr.load,op.icmpeq,op.notnull,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem review.Nulls.joinTwoNull.tv : _root_.Sem.tv _root_.Ir.doc "review.Nulls#joinTwoNull(Z)I" _root_.review.Nulls.joinTwoNull [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#lenNull()I" _root_.review.Nulls.lenNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#lenNull()I" _root_.review.Nulls.lenNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Nulls#lenNull()I"
-- tv-kinds: expr.alen,expr.const,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Nulls.lenNull.tv : _root_.Sem.tv _root_.Ir.doc "review.Nulls#lenNull()I" _root_.review.Nulls.lenNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#loopNull(I)I" _root_.review.Nulls.loopNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#loopNull(I)I" _root_.review.Nulls.loopNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Nulls#loopNull(I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.isnull,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Nulls.loopNull.tv : _root_.Sem.tv _root_.Ir.doc "review.Nulls#loopNull(I)I" _root_.review.Nulls.loopNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#mixedSlot(I)I" _root_.review.Nulls.mixedSlot _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#mixedSlot(I)I" _root_.review.Nulls.mixedSlot _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Nulls#mixedSlot(I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.load,expr.newarray,op.icmpgt,op.notnull,place.local,stmt.assign,stmt.check.newsize,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Nulls.mixedSlot.tv : _root_.Sem.tv _root_.Ir.doc "review.Nulls#mixedSlot(I)I" _root_.review.Nulls.mixedSlot [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#nullIndex([[II)I" _root_.review.Nulls.nullIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#nullIndex([[II)I" _root_.review.Nulls.nullIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Nulls#nullIndex([[II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Nulls.nullIndex.tv : _root_.Sem.tv _root_.Ir.doc "review.Nulls#nullIndex([[II)I" _root_.review.Nulls.nullIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#nullThenArr(I)I" _root_.review.Nulls.nullThenArr _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#nullThenArr(I)I" _root_.review.Nulls.nullThenArr _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Nulls#nullThenArr(I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpgt,op.notnull,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Nulls.nullThenArr.tv : _root_.Sem.tv _root_.Ir.doc "review.Nulls#nullThenArr(I)I" _root_.review.Nulls.nullThenArr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#objNull()I" _root_.review.Nulls.objNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#objNull()I" _root_.review.Nulls.objNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Nulls#objNull()I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Nulls.objNull.tv : _root_.Sem.tv _root_.Ir.doc "review.Nulls#objNull()I" _root_.review.Nulls.objNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#paramNull([I)I" _root_.review.Nulls.paramNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#paramNull([I)I" _root_.review.Nulls.paramNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Nulls#paramNull([I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.notnull,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Nulls.paramNull.tv : _root_.Sem.tv _root_.Ir.doc "review.Nulls#paramNull([I)I" _root_.review.Nulls.paramNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#reuseName(I)I" _root_.review.Nulls.reuseName _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#reuseName(I)I" _root_.review.Nulls.reuseName _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Nulls#reuseName(I)I"
-- tv-kinds: cond.nullcmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Nulls.reuseName.tv : _root_.Sem.tv _root_.Ir.doc "review.Nulls#reuseName(I)I" _root_.review.Nulls.reuseName [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#storeNull(I)V" _root_.review.Nulls.storeNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#storeNull(I)V" _root_.review.Nulls.storeNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Nulls#storeNull(I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr
-- tv-covered: yes
theorem review.Nulls.storeNull.tv : _root_.Sem.tv _root_.Ir.doc "review.Nulls#storeNull(I)V" _root_.review.Nulls.storeNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#twoNull(Z)I" _root_.review.Nulls.twoNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Nulls#twoNull(Z)I" _root_.review.Nulls.twoNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Nulls#twoNull(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.l2i,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.Z,type.arr
-- tv-covered: yes
theorem review.Nulls.twoNull.tv : _root_.Sem.tv _root_.Ir.doc "review.Nulls#twoNull(Z)I" _root_.review.Nulls.twoNull [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
