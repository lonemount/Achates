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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#allSame(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#defaultFirst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#defaultShared(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#fallChain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#nestedSwitch(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#onlyDefault(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#returnsAndBreaks(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#selectorDivides(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#sparseExtremes(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Switches#switchExpr(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#allSame(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#defaultFirst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#defaultShared(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#fallChain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#nestedSwitch(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#onlyDefault(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#returnsAndBreaks(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#selectorDivides(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#sparseExtremes(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Switches#switchExpr(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches#allSame(I)I"

achates_tv_active_leaf "active:review.Switches#allSame(I)I:0" ["review.Switches#allSame(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#allSame(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#allSame(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#allSame(I)I:0") "review.Switches#allSame(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#allSame(I)I") (achates_tv_active% "active:review.Switches#allSame(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#allSame(I)I:0") (achates_tv_active% "active:review.Switches#allSame(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#allSame(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#allSame(I)I" (achates_tv_active% "active:review.Switches#allSame(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#allSame(I)I" (achates_tv_active% "active:review.Switches#allSame(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches#allSame(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#allSame(I)I"

achates_tv_route_record _root_.Ir.doc "review.Switches#allSame(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#allSame(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#allSame(I)I:0") "review.Switches#allSame(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#allSame(I)I:0") (achates_tv_active% "active:review.Switches#allSame(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#allSame(I)I:0") "review.Switches#allSame(I)I"

achates_tv_words _root_.Ir.doc "review.Switches#allSame(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches#defaultFirst(I)I"

achates_tv_active_leaf "active:review.Switches#defaultFirst(I)I:0" ["review.Switches#defaultFirst(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0") "review.Switches#defaultFirst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#defaultFirst(I)I") (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0") (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#defaultFirst(I)I" (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#defaultFirst(I)I" (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches#defaultFirst(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#defaultFirst(I)I"

achates_tv_route_record _root_.Ir.doc "review.Switches#defaultFirst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0") "review.Switches#defaultFirst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0") (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#defaultFirst(I)I:0") "review.Switches#defaultFirst(I)I"

achates_tv_words _root_.Ir.doc "review.Switches#defaultFirst(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches#defaultShared(I)I"

achates_tv_active_leaf "active:review.Switches#defaultShared(I)I:0" ["review.Switches#defaultShared(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#defaultShared(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#defaultShared(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#defaultShared(I)I:0") "review.Switches#defaultShared(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#defaultShared(I)I") (achates_tv_active% "active:review.Switches#defaultShared(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#defaultShared(I)I:0") (achates_tv_active% "active:review.Switches#defaultShared(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#defaultShared(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#defaultShared(I)I" (achates_tv_active% "active:review.Switches#defaultShared(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#defaultShared(I)I" (achates_tv_active% "active:review.Switches#defaultShared(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches#defaultShared(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#defaultShared(I)I"

achates_tv_route_record _root_.Ir.doc "review.Switches#defaultShared(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#defaultShared(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#defaultShared(I)I:0") "review.Switches#defaultShared(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#defaultShared(I)I:0") (achates_tv_active% "active:review.Switches#defaultShared(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#defaultShared(I)I:0") "review.Switches#defaultShared(I)I"

achates_tv_words _root_.Ir.doc "review.Switches#defaultShared(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches#fallChain(I)I"

achates_tv_active_leaf "active:review.Switches#fallChain(I)I:0" ["review.Switches#fallChain(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#fallChain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#fallChain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#fallChain(I)I:0") "review.Switches#fallChain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#fallChain(I)I") (achates_tv_active% "active:review.Switches#fallChain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#fallChain(I)I:0") (achates_tv_active% "active:review.Switches#fallChain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#fallChain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#fallChain(I)I" (achates_tv_active% "active:review.Switches#fallChain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#fallChain(I)I" (achates_tv_active% "active:review.Switches#fallChain(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches#fallChain(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#fallChain(I)I"

achates_tv_route_record _root_.Ir.doc "review.Switches#fallChain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#fallChain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#fallChain(I)I:0") "review.Switches#fallChain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#fallChain(I)I:0") (achates_tv_active% "active:review.Switches#fallChain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#fallChain(I)I:0") "review.Switches#fallChain(I)I"

achates_tv_words _root_.Ir.doc "review.Switches#fallChain(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches#nestedSwitch(II)I"

achates_tv_active_leaf "active:review.Switches#nestedSwitch(II)I:0" ["review.Switches#nestedSwitch(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0") "review.Switches#nestedSwitch(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#nestedSwitch(II)I") (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0") (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#nestedSwitch(II)I" (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#nestedSwitch(II)I" (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches#nestedSwitch(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#nestedSwitch(II)I"

achates_tv_route_record _root_.Ir.doc "review.Switches#nestedSwitch(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0") "review.Switches#nestedSwitch(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0") (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#nestedSwitch(II)I:0") "review.Switches#nestedSwitch(II)I"

achates_tv_words _root_.Ir.doc "review.Switches#nestedSwitch(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches#onlyDefault(I)I"

achates_tv_active_leaf "active:review.Switches#onlyDefault(I)I:0" ["review.Switches#onlyDefault(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0") "review.Switches#onlyDefault(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#onlyDefault(I)I") (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0") (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#onlyDefault(I)I" (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#onlyDefault(I)I" (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches#onlyDefault(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#onlyDefault(I)I"

achates_tv_route_record _root_.Ir.doc "review.Switches#onlyDefault(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0") "review.Switches#onlyDefault(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0") (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#onlyDefault(I)I:0") "review.Switches#onlyDefault(I)I"

achates_tv_words _root_.Ir.doc "review.Switches#onlyDefault(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches#returnsAndBreaks(I)I"

achates_tv_active_leaf "active:review.Switches#returnsAndBreaks(I)I:0" ["review.Switches#returnsAndBreaks(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0") "review.Switches#returnsAndBreaks(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#returnsAndBreaks(I)I") (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0") (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#returnsAndBreaks(I)I" (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#returnsAndBreaks(I)I" (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches#returnsAndBreaks(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#returnsAndBreaks(I)I"

achates_tv_route_record _root_.Ir.doc "review.Switches#returnsAndBreaks(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0") "review.Switches#returnsAndBreaks(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0") (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#returnsAndBreaks(I)I:0") "review.Switches#returnsAndBreaks(I)I"

achates_tv_words _root_.Ir.doc "review.Switches#returnsAndBreaks(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches#selectorDivides(II)I"

achates_tv_active_leaf "active:review.Switches#selectorDivides(II)I:0" ["review.Switches#selectorDivides(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0") "review.Switches#selectorDivides(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#selectorDivides(II)I") (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0") (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#selectorDivides(II)I" (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#selectorDivides(II)I" (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches#selectorDivides(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#selectorDivides(II)I"

achates_tv_route_record _root_.Ir.doc "review.Switches#selectorDivides(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0") "review.Switches#selectorDivides(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0") (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#selectorDivides(II)I:0") "review.Switches#selectorDivides(II)I"

achates_tv_words _root_.Ir.doc "review.Switches#selectorDivides(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches#sparseExtremes(I)I"

achates_tv_active_leaf "active:review.Switches#sparseExtremes(I)I:0" ["review.Switches#sparseExtremes(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0") "review.Switches#sparseExtremes(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#sparseExtremes(I)I") (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0") (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#sparseExtremes(I)I" (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#sparseExtremes(I)I" (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches#sparseExtremes(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#sparseExtremes(I)I"

achates_tv_route_record _root_.Ir.doc "review.Switches#sparseExtremes(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0") "review.Switches#sparseExtremes(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0") (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#sparseExtremes(I)I:0") "review.Switches#sparseExtremes(I)I"

achates_tv_words _root_.Ir.doc "review.Switches#sparseExtremes(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Switches#switchExpr(I)I"

achates_tv_active_leaf "active:review.Switches#switchExpr(I)I:0" ["review.Switches#switchExpr(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Switches#switchExpr(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Switches#switchExpr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Switches#switchExpr(I)I:0") "review.Switches#switchExpr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Switches#switchExpr(I)I") (achates_tv_active% "active:review.Switches#switchExpr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#switchExpr(I)I:0") (achates_tv_active% "active:review.Switches#switchExpr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#switchExpr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Switches#switchExpr(I)I" (achates_tv_active% "active:review.Switches#switchExpr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Switches#switchExpr(I)I" (achates_tv_active% "active:review.Switches#switchExpr(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Switches#switchExpr(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Switches#switchExpr(I)I"

achates_tv_route_record _root_.Ir.doc "review.Switches#switchExpr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#switchExpr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#switchExpr(I)I:0") "review.Switches#switchExpr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#switchExpr(I)I:0") (achates_tv_active% "active:review.Switches#switchExpr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Switches#switchExpr(I)I:0") "review.Switches#switchExpr(I)I"

achates_tv_words _root_.Ir.doc "review.Switches#switchExpr(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#allSame(I)I" _root_.review.Switches.allSame

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#defaultFirst(I)I" _root_.review.Switches.defaultFirst

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#defaultShared(I)I" _root_.review.Switches.defaultShared

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#fallChain(I)I" _root_.review.Switches.fallChain

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#nestedSwitch(II)I" _root_.review.Switches.nestedSwitch

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#onlyDefault(I)I" _root_.review.Switches.onlyDefault

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#returnsAndBreaks(I)I" _root_.review.Switches.returnsAndBreaks

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#selectorDivides(II)I" _root_.review.Switches.selectorDivides

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#sparseExtremes(I)I" _root_.review.Switches.sparseExtremes

achates_tv_scalar_entry _root_.Ir.doc "review.Switches#switchExpr(I)I" _root_.review.Switches.switchExpr

-- tv-method: "review.Switches#allSame(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches.allSame.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#allSame(I)I" _root_.review.Switches.allSame [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches#defaultFirst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches.defaultFirst.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#defaultFirst(I)I" _root_.review.Switches.defaultFirst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches#defaultShared(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches.defaultShared.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#defaultShared(I)I" _root_.review.Switches.defaultShared [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches#fallChain(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches.fallChain.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#fallChain(I)I" _root_.review.Switches.fallChain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches#nestedSwitch(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches.nestedSwitch.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#nestedSwitch(II)I" _root_.review.Switches.nestedSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches#onlyDefault(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches.onlyDefault.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#onlyDefault(I)I" _root_.review.Switches.onlyDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches#returnsAndBreaks(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches.returnsAndBreaks.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#returnsAndBreaks(I)I" _root_.review.Switches.returnsAndBreaks [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches#selectorDivides(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches.selectorDivides.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#selectorDivides(II)I" _root_.review.Switches.selectorDivides [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches#sparseExtremes(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches.sparseExtremes.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#sparseExtremes(I)I" _root_.review.Switches.sparseExtremes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Switches#switchExpr(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Switches.switchExpr.tv : _root_.Sem.tv _root_.Ir.doc "review.Switches#switchExpr(I)I" _root_.review.Switches.switchExpr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
