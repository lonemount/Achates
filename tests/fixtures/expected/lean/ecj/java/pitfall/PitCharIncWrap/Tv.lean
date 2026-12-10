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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrap#dec(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrap#decZero()C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrap#inc(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrap#incAsInt(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrap#incMax()C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrap#loopDown(CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrap#loopWrap(CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrap#postIncValue(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrap#preIncValue(C)C"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrap#dec(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrap#decZero()C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrap#inc(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrap#incAsInt(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrap#incMax()C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrap#loopDown(CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrap#loopWrap(CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrap#postIncValue(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrap#preIncValue(C)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrap#dec(C)C"

achates_tv_active_leaf "active:pitfall.PitCharIncWrap#dec(C)C:0" ["pitfall.PitCharIncWrap#dec(C)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0") "pitfall.PitCharIncWrap#dec(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrap#dec(C)C") (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrap#dec(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrap#dec(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrap#dec(C)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrap#dec(C)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrap#dec(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0") "pitfall.PitCharIncWrap#dec(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#dec(C)C:0") "pitfall.PitCharIncWrap#dec(C)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrap#dec(C)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrap#decZero()C"

achates_tv_active_leaf "active:pitfall.PitCharIncWrap#decZero()C:0" ["pitfall.PitCharIncWrap#decZero()C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0") "pitfall.PitCharIncWrap#decZero()C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrap#decZero()C") (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrap#decZero()C" (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrap#decZero()C" (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrap#decZero()C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrap#decZero()C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrap#decZero()C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0") "pitfall.PitCharIncWrap#decZero()C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#decZero()C:0") "pitfall.PitCharIncWrap#decZero()C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrap#decZero()C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrap#inc(C)C"

achates_tv_active_leaf "active:pitfall.PitCharIncWrap#inc(C)C:0" ["pitfall.PitCharIncWrap#inc(C)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0") "pitfall.PitCharIncWrap#inc(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrap#inc(C)C") (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrap#inc(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrap#inc(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrap#inc(C)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrap#inc(C)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrap#inc(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0") "pitfall.PitCharIncWrap#inc(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#inc(C)C:0") "pitfall.PitCharIncWrap#inc(C)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrap#inc(C)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrap#incAsInt(C)I"

achates_tv_active_leaf "active:pitfall.PitCharIncWrap#incAsInt(C)I:0" ["pitfall.PitCharIncWrap#incAsInt(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0") "pitfall.PitCharIncWrap#incAsInt(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrap#incAsInt(C)I") (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrap#incAsInt(C)I" (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrap#incAsInt(C)I" (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrap#incAsInt(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrap#incAsInt(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrap#incAsInt(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0") "pitfall.PitCharIncWrap#incAsInt(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#incAsInt(C)I:0") "pitfall.PitCharIncWrap#incAsInt(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrap#incAsInt(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrap#incMax()C"

achates_tv_active_leaf "active:pitfall.PitCharIncWrap#incMax()C:0" ["pitfall.PitCharIncWrap#incMax()C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0") "pitfall.PitCharIncWrap#incMax()C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrap#incMax()C") (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrap#incMax()C" (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrap#incMax()C" (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrap#incMax()C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrap#incMax()C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrap#incMax()C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0") "pitfall.PitCharIncWrap#incMax()C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#incMax()C:0") "pitfall.PitCharIncWrap#incMax()C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrap#incMax()C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrap#loopDown(CI)I"

achates_tv_active_leaf "active:pitfall.PitCharIncWrap#loopDown(CI)I:0" ["pitfall.PitCharIncWrap#loopDown(CI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0") "pitfall.PitCharIncWrap#loopDown(CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrap#loopDown(CI)I") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrap#loopDown(CI)I" (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrap#loopDown(CI)I" (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrap#loopDown(CI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrap#loopDown(CI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrap#loopDown(CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0") "pitfall.PitCharIncWrap#loopDown(CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopDown(CI)I:0") "pitfall.PitCharIncWrap#loopDown(CI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrap#loopDown(CI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrap#loopWrap(CI)I"

achates_tv_active_leaf "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0" ["pitfall.PitCharIncWrap#loopWrap(CI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0") "pitfall.PitCharIncWrap#loopWrap(CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrap#loopWrap(CI)I") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrap#loopWrap(CI)I" (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrap#loopWrap(CI)I" (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrap#loopWrap(CI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrap#loopWrap(CI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrap#loopWrap(CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0") "pitfall.PitCharIncWrap#loopWrap(CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#loopWrap(CI)I:0") "pitfall.PitCharIncWrap#loopWrap(CI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrap#loopWrap(CI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrap#postIncValue(C)C"

achates_tv_active_leaf "active:pitfall.PitCharIncWrap#postIncValue(C)C:0" ["pitfall.PitCharIncWrap#postIncValue(C)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0") "pitfall.PitCharIncWrap#postIncValue(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrap#postIncValue(C)C") (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrap#postIncValue(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrap#postIncValue(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrap#postIncValue(C)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrap#postIncValue(C)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrap#postIncValue(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0") "pitfall.PitCharIncWrap#postIncValue(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#postIncValue(C)C:0") "pitfall.PitCharIncWrap#postIncValue(C)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrap#postIncValue(C)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrap#preIncValue(C)C"

achates_tv_active_leaf "active:pitfall.PitCharIncWrap#preIncValue(C)C:0" ["pitfall.PitCharIncWrap#preIncValue(C)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0") "pitfall.PitCharIncWrap#preIncValue(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrap#preIncValue(C)C") (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrap#preIncValue(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrap#preIncValue(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrap#preIncValue(C)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrap#preIncValue(C)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrap#preIncValue(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0") "pitfall.PitCharIncWrap#preIncValue(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrap#preIncValue(C)C:0") "pitfall.PitCharIncWrap#preIncValue(C)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrap#preIncValue(C)C"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharIncWrap.loopDown.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharIncWrap.loopDown.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharIncWrap.loopDown.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharIncWrap.loopWrap.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharIncWrap.loopWrap.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharIncWrap.loopWrap.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrap#dec(C)C" _root_.pitfall.PitCharIncWrap.dec

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrap#decZero()C" _root_.pitfall.PitCharIncWrap.decZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrap#inc(C)C" _root_.pitfall.PitCharIncWrap.inc

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrap#incAsInt(C)I" _root_.pitfall.PitCharIncWrap.incAsInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrap#incMax()C" _root_.pitfall.PitCharIncWrap.incMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrap#loopDown(CI)I" _root_.pitfall.PitCharIncWrap.loopDown

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrap#loopWrap(CI)I" _root_.pitfall.PitCharIncWrap.loopWrap

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrap#postIncValue(C)C" _root_.pitfall.PitCharIncWrap.postIncValue

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrap#preIncValue(C)C" _root_.pitfall.PitCharIncWrap.preIncValue

-- tv-method: "pitfall.PitCharIncWrap#dec(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.isub,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrap.dec.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrap#dec(C)C" _root_.pitfall.PitCharIncWrap.dec [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrap#decZero()C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.isub,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrap.decZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrap#decZero()C" _root_.pitfall.PitCharIncWrap.decZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrap#inc(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrap.inc.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrap#inc(C)C" _root_.pitfall.PitCharIncWrap.inc [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrap#incAsInt(C)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrap.incAsInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrap#incAsInt(C)I" _root_.pitfall.PitCharIncWrap.incAsInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrap#incMax()C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrap.incMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrap#incMax()C" _root_.pitfall.PitCharIncWrap.incMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrap#loopDown(CI)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.icmpge,op.isub,op.ofChar,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrap.loopDown.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrap#loopDown(CI)I" _root_.pitfall.PitCharIncWrap.loopDown [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrap#loopWrap(CI)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.icmpge,op.ofChar,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrap.loopWrap.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrap#loopWrap(CI)I" _root_.pitfall.PitCharIncWrap.loopWrap [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrap#postIncValue(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrap.postIncValue.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrap#postIncValue(C)C" _root_.pitfall.PitCharIncWrap.postIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrap#preIncValue(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrap.preIncValue.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrap#preIncValue(C)C" _root_.pitfall.PitCharIncWrap.preIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
