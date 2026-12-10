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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAccepted#callsLenOfNew(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAccepted#callsTwice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAccepted#isEven(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAccepted#isOdd(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAccepted#callsLenOfNew(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAccepted#callsTwice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAccepted#isEven(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAccepted#isOdd(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAccepted#callsLenOfNew(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnCalleeAccepted#callsLenOfNew(I)I" "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnCalleeAccepted#callsLenOfNew(I)I" "ownership.OwnCalleeAccepted#callsLenOfNew(I)I" "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0" ["ownership.OwnCalleeAccepted#callsLenOfNew(I)I", "ownership.OwnCalleeAccepted#lenOfNew(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0") "ownership.OwnCalleeAccepted#callsLenOfNew(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0") "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAccepted#callsLenOfNew(I)I") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAccepted#lenOfNew(I)I") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAccepted#callsLenOfNew(I)I" (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAccepted#callsLenOfNew(I)I" (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAccepted#callsLenOfNew(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAccepted#callsLenOfNew(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAccepted#callsLenOfNew(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0") "ownership.OwnCalleeAccepted#callsLenOfNew(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0") "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsLenOfNew(I)I:0") "ownership.OwnCalleeAccepted#callsLenOfNew(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAccepted#callsLenOfNew(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAccepted#callsTwice(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnCalleeAccepted#callsTwice(I)I" "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnCalleeAccepted#callsTwice(I)I" "ownership.OwnCalleeAccepted#callsTwice(I)I" "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0" ["ownership.OwnCalleeAccepted#callsTwice(I)I", "ownership.OwnCalleeAccepted#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0") "ownership.OwnCalleeAccepted#callsTwice(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0") "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAccepted#callsTwice(I)I") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAccepted#twice(I)I") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAccepted#callsTwice(I)I" (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAccepted#callsTwice(I)I" (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAccepted#callsTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAccepted#callsTwice(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAccepted#callsTwice(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0") "ownership.OwnCalleeAccepted#callsTwice(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0") "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#callsTwice(I)I:0") "ownership.OwnCalleeAccepted#callsTwice(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAccepted#callsTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAccepted#isEven(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnCalleeAccepted#isEven(I)I" "ownership.OwnCalleeAccepted#isOdd(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnCalleeAccepted#isEven(I)I" "ownership.OwnCalleeAccepted#isEven(I)I" "ownership.OwnCalleeAccepted#isOdd(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAccepted#isEven(I)I:0" ["ownership.OwnCalleeAccepted#isEven(I)I", "ownership.OwnCalleeAccepted#isOdd(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0") "ownership.OwnCalleeAccepted#isEven(I)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0") "ownership.OwnCalleeAccepted#isOdd(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAccepted#isEven(I)I") (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAccepted#isOdd(I)I") (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAccepted#isEven(I)I" (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAccepted#isEven(I)I" (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAccepted#isEven(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAccepted#isEven(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAccepted#isEven(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnCalleeAccepted#isOdd(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0") "ownership.OwnCalleeAccepted#isEven(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0") "ownership.OwnCalleeAccepted#isOdd(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0") "ownership.OwnCalleeAccepted#isEven(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAccepted#isEven(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAccepted#isOdd(I)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnCalleeAccepted#isOdd(I)I" "ownership.OwnCalleeAccepted#isEven(I)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnCalleeAccepted#isOdd(I)I" "ownership.OwnCalleeAccepted#isOdd(I)I" "ownership.OwnCalleeAccepted#isEven(I)I"

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAccepted#isOdd(I)I" (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAccepted#isOdd(I)I" (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAccepted#isOdd(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAccepted#isOdd(I)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#isEven(I)I:0") "ownership.OwnCalleeAccepted#isOdd(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAccepted#isOdd(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0" ["ownership.OwnCalleeAccepted#lenOfNew(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0") "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAccepted#lenOfNew(I)I") (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAccepted#lenOfNew(I)I" (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAccepted#lenOfNew(I)I" (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0") "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#lenOfNew(I)I:0") "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAccepted#lenOfNew(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_active_leaf "active:ownership.OwnCalleeAccepted#twice(I)I:0" ["ownership.OwnCalleeAccepted#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0") "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnCalleeAccepted#twice(I)I") (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnCalleeAccepted#twice(I)I" (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnCalleeAccepted#twice(I)I" (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0") "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0") (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnCalleeAccepted#twice(I)I:0") "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnCalleeAccepted#twice(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isOdd
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isOdd
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isOdd
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isOdd "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isEven "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isOdd "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isOdd "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isOdd "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnCalleeAccepted.isOdd "method" 2

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.ownership.OwnCalleeAccepted.isEven "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.ownership.OwnCalleeAccepted.isOdd "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAccepted#callsLenOfNew(I)I" _root_.ownership.OwnCalleeAccepted.callsLenOfNew

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAccepted#callsTwice(I)I" _root_.ownership.OwnCalleeAccepted.callsTwice

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAccepted#isEven(I)I" _root_.ownership.OwnCalleeAccepted.isEven

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAccepted#isOdd(I)I" _root_.ownership.OwnCalleeAccepted.isOdd

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAccepted#lenOfNew(I)I" _root_.ownership.OwnCalleeAccepted.lenOfNew

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnCalleeAccepted#twice(I)I" _root_.ownership.OwnCalleeAccepted.twice

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAccepted#lenOfNew(I)I" _root_.ownership.OwnCalleeAccepted.lenOfNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAccepted#lenOfNew(I)I" _root_.ownership.OwnCalleeAccepted.lenOfNew _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCalleeAccepted#lenOfNew(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnCalleeAccepted.lenOfNew.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAccepted#lenOfNew(I)I" _root_.ownership.OwnCalleeAccepted.lenOfNew [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAccepted#callsLenOfNew(I)I" _root_.ownership.OwnCalleeAccepted.callsLenOfNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnCalleeAccepted#callsLenOfNew(I)I" _root_.ownership.OwnCalleeAccepted.callsLenOfNew _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnCalleeAccepted#callsLenOfNew(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnCalleeAccepted.callsLenOfNew.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAccepted#callsLenOfNew(I)I" _root_.ownership.OwnCalleeAccepted.callsLenOfNew [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.OwnCalleeAccepted#twice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnCalleeAccepted.twice.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAccepted#twice(I)I" _root_.ownership.OwnCalleeAccepted.twice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.OwnCalleeAccepted#callsTwice(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnCalleeAccepted.callsTwice.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAccepted#callsTwice(I)I" _root_.ownership.OwnCalleeAccepted.callsTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.OwnCalleeAccepted#isEven(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnCalleeAccepted.isEven.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAccepted#isEven(I)I" _root_.ownership.OwnCalleeAccepted.isEven [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "ownership.OwnCalleeAccepted#isOdd(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpne,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem ownership.OwnCalleeAccepted.isOdd.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnCalleeAccepted#isOdd(I)I" _root_.ownership.OwnCalleeAccepted.isOdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
