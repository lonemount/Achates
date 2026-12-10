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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrapKt#dec(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrapKt#decZero()C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrapKt#inc(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrapKt#incAsInt(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrapKt#incMax()C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrapKt#loopDown(CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrapKt#loopWrap(CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrapKt#postIncValue(C)C"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharIncWrapKt#preIncValue(C)C"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrapKt#dec(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrapKt#decZero()C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrapKt#inc(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrapKt#incAsInt(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrapKt#incMax()C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrapKt#loopDown(CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrapKt#loopWrap(CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrapKt#postIncValue(C)C"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharIncWrapKt#preIncValue(C)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrapKt#dec(C)C"

achates_tv_active_leaf "active:pitfall.PitCharIncWrapKt#dec(C)C:0" ["pitfall.PitCharIncWrapKt#dec(C)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0") "pitfall.PitCharIncWrapKt#dec(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrapKt#dec(C)C") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrapKt#dec(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrapKt#dec(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#dec(C)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#dec(C)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrapKt#dec(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0") "pitfall.PitCharIncWrapKt#dec(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#dec(C)C:0") "pitfall.PitCharIncWrapKt#dec(C)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrapKt#dec(C)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrapKt#decZero()C"

achates_tv_active_leaf "active:pitfall.PitCharIncWrapKt#decZero()C:0" ["pitfall.PitCharIncWrapKt#decZero()C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0") "pitfall.PitCharIncWrapKt#decZero()C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrapKt#decZero()C") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrapKt#decZero()C" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrapKt#decZero()C" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#decZero()C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#decZero()C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrapKt#decZero()C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0") "pitfall.PitCharIncWrapKt#decZero()C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#decZero()C:0") "pitfall.PitCharIncWrapKt#decZero()C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrapKt#decZero()C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrapKt#inc(C)C"

achates_tv_active_leaf "active:pitfall.PitCharIncWrapKt#inc(C)C:0" ["pitfall.PitCharIncWrapKt#inc(C)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0") "pitfall.PitCharIncWrapKt#inc(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrapKt#inc(C)C") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrapKt#inc(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrapKt#inc(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#inc(C)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#inc(C)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrapKt#inc(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0") "pitfall.PitCharIncWrapKt#inc(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#inc(C)C:0") "pitfall.PitCharIncWrapKt#inc(C)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrapKt#inc(C)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrapKt#incAsInt(C)I"

achates_tv_active_leaf "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0" ["pitfall.PitCharIncWrapKt#incAsInt(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0") "pitfall.PitCharIncWrapKt#incAsInt(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrapKt#incAsInt(C)I") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrapKt#incAsInt(C)I" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrapKt#incAsInt(C)I" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#incAsInt(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#incAsInt(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrapKt#incAsInt(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0") "pitfall.PitCharIncWrapKt#incAsInt(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incAsInt(C)I:0") "pitfall.PitCharIncWrapKt#incAsInt(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrapKt#incAsInt(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrapKt#incMax()C"

achates_tv_active_leaf "active:pitfall.PitCharIncWrapKt#incMax()C:0" ["pitfall.PitCharIncWrapKt#incMax()C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0") "pitfall.PitCharIncWrapKt#incMax()C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrapKt#incMax()C") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrapKt#incMax()C" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrapKt#incMax()C" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#incMax()C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#incMax()C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrapKt#incMax()C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0") "pitfall.PitCharIncWrapKt#incMax()C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#incMax()C:0") "pitfall.PitCharIncWrapKt#incMax()C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrapKt#incMax()C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopDown(CI)I"

achates_tv_active_leaf "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0" ["pitfall.PitCharIncWrapKt#loopDown(CI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0") "pitfall.PitCharIncWrapKt#loopDown(CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopDown(CI)I") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopDown(CI)I" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopDown(CI)I" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopDown(CI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopDown(CI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopDown(CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0") "pitfall.PitCharIncWrapKt#loopDown(CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopDown(CI)I:0") "pitfall.PitCharIncWrapKt#loopDown(CI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopDown(CI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopWrap(CI)I"

achates_tv_active_leaf "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0" ["pitfall.PitCharIncWrapKt#loopWrap(CI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0") "pitfall.PitCharIncWrapKt#loopWrap(CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopWrap(CI)I") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopWrap(CI)I" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopWrap(CI)I" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopWrap(CI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopWrap(CI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopWrap(CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0") "pitfall.PitCharIncWrapKt#loopWrap(CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#loopWrap(CI)I:0") "pitfall.PitCharIncWrapKt#loopWrap(CI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopWrap(CI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrapKt#postIncValue(C)C"

achates_tv_active_leaf "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0" ["pitfall.PitCharIncWrapKt#postIncValue(C)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0") "pitfall.PitCharIncWrapKt#postIncValue(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrapKt#postIncValue(C)C") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrapKt#postIncValue(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrapKt#postIncValue(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#postIncValue(C)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#postIncValue(C)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrapKt#postIncValue(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0") "pitfall.PitCharIncWrapKt#postIncValue(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#postIncValue(C)C:0") "pitfall.PitCharIncWrapKt#postIncValue(C)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrapKt#postIncValue(C)C"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharIncWrapKt#preIncValue(C)C"

achates_tv_active_leaf "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0" ["pitfall.PitCharIncWrapKt#preIncValue(C)C"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0") "pitfall.PitCharIncWrapKt#preIncValue(C)C"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharIncWrapKt#preIncValue(C)C") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharIncWrapKt#preIncValue(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharIncWrapKt#preIncValue(C)C" (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#preIncValue(C)C"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharIncWrapKt#preIncValue(C)C"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharIncWrapKt#preIncValue(C)C"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0") "pitfall.PitCharIncWrapKt#preIncValue(C)C"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharIncWrapKt#preIncValue(C)C:0") "pitfall.PitCharIncWrapKt#preIncValue(C)C"

achates_tv_words _root_.Ir.doc "pitfall.PitCharIncWrapKt#preIncValue(C)C"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharIncWrapKt.loopDown.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharIncWrapKt.loopDown.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharIncWrapKt.loopDown.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharIncWrapKt.loopWrap.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharIncWrapKt.loopWrap.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharIncWrapKt.loopWrap.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrapKt#dec(C)C" _root_.pitfall.PitCharIncWrapKt.dec

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrapKt#decZero()C" _root_.pitfall.PitCharIncWrapKt.decZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrapKt#inc(C)C" _root_.pitfall.PitCharIncWrapKt.inc

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrapKt#incAsInt(C)I" _root_.pitfall.PitCharIncWrapKt.incAsInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrapKt#incMax()C" _root_.pitfall.PitCharIncWrapKt.incMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopDown(CI)I" _root_.pitfall.PitCharIncWrapKt.loopDown

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopWrap(CI)I" _root_.pitfall.PitCharIncWrapKt.loopWrap

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrapKt#postIncValue(C)C" _root_.pitfall.PitCharIncWrapKt.postIncValue

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharIncWrapKt#preIncValue(C)C" _root_.pitfall.PitCharIncWrapKt.preIncValue

-- tv-method: "pitfall.PitCharIncWrapKt#dec(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrapKt.dec.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrapKt#dec(C)C" _root_.pitfall.PitCharIncWrapKt.dec [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrapKt#decZero()C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrapKt.decZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrapKt#decZero()C" _root_.pitfall.PitCharIncWrapKt.decZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrapKt#inc(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrapKt.inc.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrapKt#inc(C)C" _root_.pitfall.PitCharIncWrapKt.inc [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrapKt#incAsInt(C)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrapKt.incAsInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrapKt#incAsInt(C)I" _root_.pitfall.PitCharIncWrapKt.incAsInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrapKt#incMax()C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrapKt.incMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrapKt#incMax()C" _root_.pitfall.PitCharIncWrapKt.incMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrapKt#loopDown(CI)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.icmpge,op.ofChar,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrapKt.loopDown.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopDown(CI)I" _root_.pitfall.PitCharIncWrapKt.loopDown [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrapKt#loopWrap(CI)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.icmpge,op.ofChar,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrapKt.loopWrap.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrapKt#loopWrap(CI)I" _root_.pitfall.PitCharIncWrapKt.loopWrap [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrapKt#postIncValue(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrapKt.postIncValue.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrapKt#postIncValue(C)C" _root_.pitfall.PitCharIncWrapKt.postIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharIncWrapKt#preIncValue(C)C"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.ofChar,op.toChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharIncWrapKt.preIncValue.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharIncWrapKt#preIncValue(C)C" _root_.pitfall.PitCharIncWrapKt.preIncValue [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
