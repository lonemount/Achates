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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignIntKt#divRemIdentity(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignIntKt#floorMod(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignIntKt#rem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignIntKt#remByNegThree(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignIntKt#remByThree(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignIntKt#remNegSevenBy(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignIntKt#remSevenBy(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignIntKt#divRemIdentity(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignIntKt#floorMod(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignIntKt#rem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignIntKt#remByNegThree(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignIntKt#remByThree(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignIntKt#remNegSevenBy(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignIntKt#remSevenBy(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignIntKt#divRemIdentity(II)I"

achates_tv_active_leaf "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0" ["pitfall.PitRemSignIntKt#divRemIdentity(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0") "pitfall.PitRemSignIntKt#divRemIdentity(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignIntKt#divRemIdentity(II)I") (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignIntKt#divRemIdentity(II)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignIntKt#divRemIdentity(II)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#divRemIdentity(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#divRemIdentity(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignIntKt#divRemIdentity(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0") "pitfall.PitRemSignIntKt#divRemIdentity(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#divRemIdentity(II)I:0") "pitfall.PitRemSignIntKt#divRemIdentity(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignIntKt#divRemIdentity(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignIntKt#floorMod(II)I"

achates_tv_active_leaf "active:pitfall.PitRemSignIntKt#floorMod(II)I:0" ["pitfall.PitRemSignIntKt#floorMod(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0") "pitfall.PitRemSignIntKt#floorMod(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignIntKt#floorMod(II)I") (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignIntKt#floorMod(II)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignIntKt#floorMod(II)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#floorMod(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#floorMod(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignIntKt#floorMod(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0") "pitfall.PitRemSignIntKt#floorMod(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#floorMod(II)I:0") "pitfall.PitRemSignIntKt#floorMod(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignIntKt#floorMod(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignIntKt#rem(II)I"

achates_tv_active_leaf "active:pitfall.PitRemSignIntKt#rem(II)I:0" ["pitfall.PitRemSignIntKt#rem(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0") "pitfall.PitRemSignIntKt#rem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignIntKt#rem(II)I") (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignIntKt#rem(II)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignIntKt#rem(II)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#rem(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#rem(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignIntKt#rem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0") "pitfall.PitRemSignIntKt#rem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#rem(II)I:0") "pitfall.PitRemSignIntKt#rem(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignIntKt#rem(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignIntKt#remByNegThree(I)I"

achates_tv_active_leaf "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0" ["pitfall.PitRemSignIntKt#remByNegThree(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0") "pitfall.PitRemSignIntKt#remByNegThree(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignIntKt#remByNegThree(I)I") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignIntKt#remByNegThree(I)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignIntKt#remByNegThree(I)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#remByNegThree(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#remByNegThree(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignIntKt#remByNegThree(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0") "pitfall.PitRemSignIntKt#remByNegThree(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByNegThree(I)I:0") "pitfall.PitRemSignIntKt#remByNegThree(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignIntKt#remByNegThree(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignIntKt#remByThree(I)I"

achates_tv_active_leaf "active:pitfall.PitRemSignIntKt#remByThree(I)I:0" ["pitfall.PitRemSignIntKt#remByThree(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0") "pitfall.PitRemSignIntKt#remByThree(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignIntKt#remByThree(I)I") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignIntKt#remByThree(I)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignIntKt#remByThree(I)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#remByThree(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#remByThree(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignIntKt#remByThree(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0") "pitfall.PitRemSignIntKt#remByThree(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remByThree(I)I:0") "pitfall.PitRemSignIntKt#remByThree(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignIntKt#remByThree(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignIntKt#remNegSevenBy(I)I"

achates_tv_active_leaf "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0" ["pitfall.PitRemSignIntKt#remNegSevenBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0") "pitfall.PitRemSignIntKt#remNegSevenBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignIntKt#remNegSevenBy(I)I") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignIntKt#remNegSevenBy(I)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignIntKt#remNegSevenBy(I)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#remNegSevenBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#remNegSevenBy(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignIntKt#remNegSevenBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0") "pitfall.PitRemSignIntKt#remNegSevenBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remNegSevenBy(I)I:0") "pitfall.PitRemSignIntKt#remNegSevenBy(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignIntKt#remNegSevenBy(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignIntKt#remSevenBy(I)I"

achates_tv_active_leaf "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0" ["pitfall.PitRemSignIntKt#remSevenBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0") "pitfall.PitRemSignIntKt#remSevenBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignIntKt#remSevenBy(I)I") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignIntKt#remSevenBy(I)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignIntKt#remSevenBy(I)I" (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#remSevenBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignIntKt#remSevenBy(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignIntKt#remSevenBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0") "pitfall.PitRemSignIntKt#remSevenBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignIntKt#remSevenBy(I)I:0") "pitfall.PitRemSignIntKt#remSevenBy(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignIntKt#remSevenBy(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignIntKt#divRemIdentity(II)I" _root_.pitfall.PitRemSignIntKt.divRemIdentity

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignIntKt#floorMod(II)I" _root_.pitfall.PitRemSignIntKt.floorMod

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignIntKt#rem(II)I" _root_.pitfall.PitRemSignIntKt.rem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignIntKt#remByNegThree(I)I" _root_.pitfall.PitRemSignIntKt.remByNegThree

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignIntKt#remByThree(I)I" _root_.pitfall.PitRemSignIntKt.remByThree

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignIntKt#remNegSevenBy(I)I" _root_.pitfall.PitRemSignIntKt.remNegSevenBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignIntKt#remSevenBy(I)I" _root_.pitfall.PitRemSignIntKt.remSevenBy

-- tv-method: "pitfall.PitRemSignIntKt#divRemIdentity(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,op.imul,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignIntKt.divRemIdentity.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignIntKt#divRemIdentity(II)I" _root_.pitfall.PitRemSignIntKt.divRemIdentity [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignIntKt#floorMod(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignIntKt.floorMod.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignIntKt#floorMod(II)I" _root_.pitfall.PitRemSignIntKt.floorMod [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignIntKt#rem(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignIntKt.rem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignIntKt#rem(II)I" _root_.pitfall.PitRemSignIntKt.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignIntKt#remByNegThree(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignIntKt.remByNegThree.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignIntKt#remByNegThree(I)I" _root_.pitfall.PitRemSignIntKt.remByNegThree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignIntKt#remByThree(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignIntKt.remByThree.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignIntKt#remByThree(I)I" _root_.pitfall.PitRemSignIntKt.remByThree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignIntKt#remNegSevenBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignIntKt.remNegSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignIntKt#remNegSevenBy(I)I" _root_.pitfall.PitRemSignIntKt.remNegSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignIntKt#remSevenBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignIntKt.remSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignIntKt#remSevenBy(I)I" _root_.pitfall.PitRemSignIntKt.remSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
