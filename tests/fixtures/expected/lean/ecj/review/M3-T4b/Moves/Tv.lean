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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Moves#freshCopiedThenMoved([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Moves#freshGridReturned(I)[[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Moves#freshReturnedAfterWrites(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Moves#longFresh(I)[J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Moves#moveInBothArms([[III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Moves#moveIntoFreshThenRow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Moves#moveThenReadOldLocal([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Moves#threeDeep([[[III)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#freshCopiedThenMoved([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#freshGridReturned(I)[[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#freshReturnedAfterWrites(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#longFresh(I)[J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#moveInBothArms([[III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#moveIntoFreshThenRow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#moveThenReadOldLocal([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#threeDeep([[[III)V"

achates_tv_activation_root _root_.Ir.doc "review.Moves#freshCopiedThenMoved([[I)I"

achates_tv_active_leaf "active:review.Moves#freshCopiedThenMoved([[I)I:0" ["review.Moves#freshCopiedThenMoved([[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0") "review.Moves#freshCopiedThenMoved([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Moves#freshCopiedThenMoved([[I)I") (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0") (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Moves#freshCopiedThenMoved([[I)I" (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Moves#freshCopiedThenMoved([[I)I" (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Moves#freshCopiedThenMoved([[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Moves#freshCopiedThenMoved([[I)I"

achates_tv_route_record _root_.Ir.doc "review.Moves#freshCopiedThenMoved([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0") "review.Moves#freshCopiedThenMoved([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0") (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshCopiedThenMoved([[I)I:0") "review.Moves#freshCopiedThenMoved([[I)I"

achates_tv_words _root_.Ir.doc "review.Moves#freshCopiedThenMoved([[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Moves#freshGridReturned(I)[[I"

achates_tv_active_leaf "active:review.Moves#freshGridReturned(I)[[I:0" ["review.Moves#freshGridReturned(I)[[I"]

achates_tv_order_key (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0") "review.Moves#freshGridReturned(I)[[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Moves#freshGridReturned(I)[[I") (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0") (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Moves#freshGridReturned(I)[[I" (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Moves#freshGridReturned(I)[[I" (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0")

achates_tv_reads _root_.Ir.doc "review.Moves#freshGridReturned(I)[[I"

achates_tv_empty_reads _root_.Ir.doc "review.Moves#freshGridReturned(I)[[I"

achates_tv_route_record _root_.Ir.doc "review.Moves#freshGridReturned(I)[[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0") "review.Moves#freshGridReturned(I)[[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0") (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshGridReturned(I)[[I:0") "review.Moves#freshGridReturned(I)[[I"

achates_tv_words _root_.Ir.doc "review.Moves#freshGridReturned(I)[[I"

achates_tv_activation_root _root_.Ir.doc "review.Moves#freshReturnedAfterWrites(I)[I"

achates_tv_active_leaf "active:review.Moves#freshReturnedAfterWrites(I)[I:0" ["review.Moves#freshReturnedAfterWrites(I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0") "review.Moves#freshReturnedAfterWrites(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Moves#freshReturnedAfterWrites(I)[I") (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0") (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Moves#freshReturnedAfterWrites(I)[I" (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Moves#freshReturnedAfterWrites(I)[I" (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0")

achates_tv_reads _root_.Ir.doc "review.Moves#freshReturnedAfterWrites(I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.Moves#freshReturnedAfterWrites(I)[I"

achates_tv_route_record _root_.Ir.doc "review.Moves#freshReturnedAfterWrites(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0") "review.Moves#freshReturnedAfterWrites(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0") (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#freshReturnedAfterWrites(I)[I:0") "review.Moves#freshReturnedAfterWrites(I)[I"

achates_tv_words _root_.Ir.doc "review.Moves#freshReturnedAfterWrites(I)[I"

achates_tv_activation_root _root_.Ir.doc "review.Moves#longFresh(I)[J"

achates_tv_active_leaf "active:review.Moves#longFresh(I)[J:0" ["review.Moves#longFresh(I)[J"]

achates_tv_order_key (achates_tv_active% "active:review.Moves#longFresh(I)[J:0") 0

achates_tv_order (achates_tv_active% "active:review.Moves#longFresh(I)[J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Moves#longFresh(I)[J:0") "review.Moves#longFresh(I)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Moves#longFresh(I)[J") (achates_tv_active% "active:review.Moves#longFresh(I)[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#longFresh(I)[J:0") (achates_tv_active% "active:review.Moves#longFresh(I)[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#longFresh(I)[J:0")

achates_tv_activation_included _root_.Ir.doc "review.Moves#longFresh(I)[J" (achates_tv_active% "active:review.Moves#longFresh(I)[J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Moves#longFresh(I)[J" (achates_tv_active% "active:review.Moves#longFresh(I)[J:0")

achates_tv_reads _root_.Ir.doc "review.Moves#longFresh(I)[J"

achates_tv_empty_reads _root_.Ir.doc "review.Moves#longFresh(I)[J"

achates_tv_route_record _root_.Ir.doc "review.Moves#longFresh(I)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#longFresh(I)[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#longFresh(I)[J:0") "review.Moves#longFresh(I)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#longFresh(I)[J:0") (achates_tv_active% "active:review.Moves#longFresh(I)[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#longFresh(I)[J:0") "review.Moves#longFresh(I)[J"

achates_tv_words _root_.Ir.doc "review.Moves#longFresh(I)[J"

achates_tv_activation_root _root_.Ir.doc "review.Moves#moveInBothArms([[III)I"

achates_tv_active_leaf "active:review.Moves#moveInBothArms([[III)I:0" ["review.Moves#moveInBothArms([[III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0") "review.Moves#moveInBothArms([[III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Moves#moveInBothArms([[III)I") (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0") (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Moves#moveInBothArms([[III)I" (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Moves#moveInBothArms([[III)I" (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0")

achates_tv_reads _root_.Ir.doc "review.Moves#moveInBothArms([[III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Moves#moveInBothArms([[III)I"

achates_tv_route_record _root_.Ir.doc "review.Moves#moveInBothArms([[III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0") "review.Moves#moveInBothArms([[III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0") (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveInBothArms([[III)I:0") "review.Moves#moveInBothArms([[III)I"

achates_tv_words _root_.Ir.doc "review.Moves#moveInBothArms([[III)I"

achates_tv_activation_root _root_.Ir.doc "review.Moves#moveIntoFreshThenRow(I)I"

achates_tv_active_leaf "active:review.Moves#moveIntoFreshThenRow(I)I:0" ["review.Moves#moveIntoFreshThenRow(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0") "review.Moves#moveIntoFreshThenRow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Moves#moveIntoFreshThenRow(I)I") (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0") (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Moves#moveIntoFreshThenRow(I)I" (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Moves#moveIntoFreshThenRow(I)I" (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Moves#moveIntoFreshThenRow(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Moves#moveIntoFreshThenRow(I)I"

achates_tv_route_record _root_.Ir.doc "review.Moves#moveIntoFreshThenRow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0") "review.Moves#moveIntoFreshThenRow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0") (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveIntoFreshThenRow(I)I:0") "review.Moves#moveIntoFreshThenRow(I)I"

achates_tv_words _root_.Ir.doc "review.Moves#moveIntoFreshThenRow(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Moves#moveThenReadOldLocal([[II)I"

achates_tv_active_leaf "active:review.Moves#moveThenReadOldLocal([[II)I:0" ["review.Moves#moveThenReadOldLocal([[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0") "review.Moves#moveThenReadOldLocal([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Moves#moveThenReadOldLocal([[II)I") (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0") (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Moves#moveThenReadOldLocal([[II)I" (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Moves#moveThenReadOldLocal([[II)I" (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Moves#moveThenReadOldLocal([[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Moves#moveThenReadOldLocal([[II)I"

achates_tv_route_record _root_.Ir.doc "review.Moves#moveThenReadOldLocal([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0") "review.Moves#moveThenReadOldLocal([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0") (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#moveThenReadOldLocal([[II)I:0") "review.Moves#moveThenReadOldLocal([[II)I"

achates_tv_words _root_.Ir.doc "review.Moves#moveThenReadOldLocal([[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Moves#threeDeep([[[III)V"

achates_tv_active_leaf "active:review.Moves#threeDeep([[[III)V:0" ["review.Moves#threeDeep([[[III)V"]

achates_tv_order_key (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0") "review.Moves#threeDeep([[[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Moves#threeDeep([[[III)V") (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0") (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Moves#threeDeep([[[III)V" (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Moves#threeDeep([[[III)V" (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0")

achates_tv_reads _root_.Ir.doc "review.Moves#threeDeep([[[III)V"

achates_tv_empty_reads _root_.Ir.doc "review.Moves#threeDeep([[[III)V"

achates_tv_route_record _root_.Ir.doc "review.Moves#threeDeep([[[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0") "review.Moves#threeDeep([[[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0") (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Moves#threeDeep([[[III)V:0") "review.Moves#threeDeep([[[III)V"

achates_tv_words _root_.Ir.doc "review.Moves#threeDeep([[[III)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Moves.freshReturnedAfterWrites.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Moves.freshReturnedAfterWrites.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Moves.freshReturnedAfterWrites.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Moves#freshCopiedThenMoved([[I)I" _root_.review.Moves.freshCopiedThenMoved

achates_tv_scalar_entry _root_.Ir.doc "review.Moves#freshGridReturned(I)[[I" _root_.review.Moves.freshGridReturned

achates_tv_scalar_entry _root_.Ir.doc "review.Moves#freshReturnedAfterWrites(I)[I" _root_.review.Moves.freshReturnedAfterWrites

achates_tv_scalar_entry _root_.Ir.doc "review.Moves#longFresh(I)[J" _root_.review.Moves.longFresh

achates_tv_scalar_entry _root_.Ir.doc "review.Moves#moveInBothArms([[III)I" _root_.review.Moves.moveInBothArms

achates_tv_scalar_entry _root_.Ir.doc "review.Moves#moveIntoFreshThenRow(I)I" _root_.review.Moves.moveIntoFreshThenRow

achates_tv_scalar_entry _root_.Ir.doc "review.Moves#moveThenReadOldLocal([[II)I" _root_.review.Moves.moveThenReadOldLocal

achates_tv_scalar_entry _root_.Ir.doc "review.Moves#threeDeep([[[III)V" _root_.review.Moves.threeDeep

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#freshCopiedThenMoved([[I)I" _root_.review.Moves.freshCopiedThenMoved _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#freshCopiedThenMoved([[I)I" _root_.review.Moves.freshCopiedThenMoved _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Moves#freshCopiedThenMoved([[I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Moves.freshCopiedThenMoved.tv : _root_.Sem.tv _root_.Ir.doc "review.Moves#freshCopiedThenMoved([[I)I" _root_.review.Moves.freshCopiedThenMoved [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#freshGridReturned(I)[[I" _root_.review.Moves.freshGridReturned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#freshGridReturned(I)[[I" _root_.review.Moves.freshGridReturned _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Moves#freshGridReturned(I)[[I"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Moves.freshGridReturned.tv : _root_.Sem.tv _root_.Ir.doc "review.Moves#freshGridReturned(I)[[I" _root_.review.Moves.freshGridReturned [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#freshReturnedAfterWrites(I)[I" _root_.review.Moves.freshReturnedAfterWrites _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#freshReturnedAfterWrites(I)[I" _root_.review.Moves.freshReturnedAfterWrites _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Moves#freshReturnedAfterWrites(I)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Moves.freshReturnedAfterWrites.tv : _root_.Sem.tv _root_.Ir.doc "review.Moves#freshReturnedAfterWrites(I)[I" _root_.review.Moves.freshReturnedAfterWrites [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#longFresh(I)[J" _root_.review.Moves.longFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#longFresh(I)[J" _root_.review.Moves.longFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Moves#longFresh(I)[J"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.isub,op.lmul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem review.Moves.longFresh.tv : _root_.Sem.tv _root_.Ir.doc "review.Moves#longFresh(I)[J" _root_.review.Moves.longFresh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#moveInBothArms([[III)I" _root_.review.Moves.moveInBothArms _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#moveInBothArms([[III)I" _root_.review.Moves.moveInBothArms _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Moves#moveInBothArms([[III)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmple,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Moves.moveInBothArms.tv : _root_.Sem.tv _root_.Ir.doc "review.Moves#moveInBothArms([[III)I" _root_.review.Moves.moveInBothArms [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#moveIntoFreshThenRow(I)I" _root_.review.Moves.moveIntoFreshThenRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#moveIntoFreshThenRow(I)I" _root_.review.Moves.moveIntoFreshThenRow _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Moves#moveIntoFreshThenRow(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.multianewarray,expr.newarray,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Moves.moveIntoFreshThenRow.tv : _root_.Sem.tv _root_.Ir.doc "review.Moves#moveIntoFreshThenRow(I)I" _root_.review.Moves.moveIntoFreshThenRow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#moveThenReadOldLocal([[II)I" _root_.review.Moves.moveThenReadOldLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#moveThenReadOldLocal([[II)I" _root_.review.Moves.moveThenReadOldLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Moves#moveThenReadOldLocal([[II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Moves.moveThenReadOldLocal.tv : _root_.Sem.tv _root_.Ir.doc "review.Moves#moveThenReadOldLocal([[II)I" _root_.review.Moves.moveThenReadOldLocal [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#threeDeep([[[III)V" _root_.review.Moves.threeDeep _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Moves#threeDeep([[[III)V" _root_.review.Moves.threeDeep _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Moves#threeDeep([[[III)V"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Moves.threeDeep.tv : _root_.Sem.tv _root_.Ir.doc "review.Moves#threeDeep([[[III)V" _root_.review.Moves.threeDeep [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
