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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignInt#divRemIdentity(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignInt#floorMod(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignInt#rem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignInt#remByNegThree(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignInt#remByThree(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignInt#remNegSevenBy(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignInt#remSevenBy(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignInt#divRemIdentity(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignInt#floorMod(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignInt#rem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignInt#remByNegThree(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignInt#remByThree(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignInt#remNegSevenBy(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignInt#remSevenBy(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignInt#divRemIdentity(II)I"

achates_tv_active_leaf "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0" ["pitfall.PitRemSignInt#divRemIdentity(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0") "pitfall.PitRemSignInt#divRemIdentity(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignInt#divRemIdentity(II)I") (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignInt#divRemIdentity(II)I" (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignInt#divRemIdentity(II)I" (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignInt#divRemIdentity(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignInt#divRemIdentity(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignInt#divRemIdentity(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0") "pitfall.PitRemSignInt#divRemIdentity(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#divRemIdentity(II)I:0") "pitfall.PitRemSignInt#divRemIdentity(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignInt#divRemIdentity(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignInt#floorMod(II)I"

achates_tv_active_leaf "active:pitfall.PitRemSignInt#floorMod(II)I:0" ["pitfall.PitRemSignInt#floorMod(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0") "pitfall.PitRemSignInt#floorMod(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignInt#floorMod(II)I") (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignInt#floorMod(II)I" (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignInt#floorMod(II)I" (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignInt#floorMod(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignInt#floorMod(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignInt#floorMod(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0") "pitfall.PitRemSignInt#floorMod(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#floorMod(II)I:0") "pitfall.PitRemSignInt#floorMod(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignInt#floorMod(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignInt#rem(II)I"

achates_tv_active_leaf "active:pitfall.PitRemSignInt#rem(II)I:0" ["pitfall.PitRemSignInt#rem(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0") "pitfall.PitRemSignInt#rem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignInt#rem(II)I") (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignInt#rem(II)I" (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignInt#rem(II)I" (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignInt#rem(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignInt#rem(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignInt#rem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0") "pitfall.PitRemSignInt#rem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#rem(II)I:0") "pitfall.PitRemSignInt#rem(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignInt#rem(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignInt#remByNegThree(I)I"

achates_tv_active_leaf "active:pitfall.PitRemSignInt#remByNegThree(I)I:0" ["pitfall.PitRemSignInt#remByNegThree(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0") "pitfall.PitRemSignInt#remByNegThree(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignInt#remByNegThree(I)I") (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignInt#remByNegThree(I)I" (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignInt#remByNegThree(I)I" (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignInt#remByNegThree(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignInt#remByNegThree(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignInt#remByNegThree(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0") "pitfall.PitRemSignInt#remByNegThree(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remByNegThree(I)I:0") "pitfall.PitRemSignInt#remByNegThree(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignInt#remByNegThree(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignInt#remByThree(I)I"

achates_tv_active_leaf "active:pitfall.PitRemSignInt#remByThree(I)I:0" ["pitfall.PitRemSignInt#remByThree(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0") "pitfall.PitRemSignInt#remByThree(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignInt#remByThree(I)I") (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignInt#remByThree(I)I" (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignInt#remByThree(I)I" (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignInt#remByThree(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignInt#remByThree(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignInt#remByThree(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0") "pitfall.PitRemSignInt#remByThree(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remByThree(I)I:0") "pitfall.PitRemSignInt#remByThree(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignInt#remByThree(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignInt#remNegSevenBy(I)I"

achates_tv_active_leaf "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0" ["pitfall.PitRemSignInt#remNegSevenBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0") "pitfall.PitRemSignInt#remNegSevenBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignInt#remNegSevenBy(I)I") (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignInt#remNegSevenBy(I)I" (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignInt#remNegSevenBy(I)I" (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignInt#remNegSevenBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignInt#remNegSevenBy(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignInt#remNegSevenBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0") "pitfall.PitRemSignInt#remNegSevenBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remNegSevenBy(I)I:0") "pitfall.PitRemSignInt#remNegSevenBy(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignInt#remNegSevenBy(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignInt#remSevenBy(I)I"

achates_tv_active_leaf "active:pitfall.PitRemSignInt#remSevenBy(I)I:0" ["pitfall.PitRemSignInt#remSevenBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0") "pitfall.PitRemSignInt#remSevenBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignInt#remSevenBy(I)I") (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignInt#remSevenBy(I)I" (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignInt#remSevenBy(I)I" (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignInt#remSevenBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignInt#remSevenBy(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignInt#remSevenBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0") "pitfall.PitRemSignInt#remSevenBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0") (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignInt#remSevenBy(I)I:0") "pitfall.PitRemSignInt#remSevenBy(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignInt#remSevenBy(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignInt#divRemIdentity(II)I" _root_.pitfall.PitRemSignInt.divRemIdentity

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignInt#floorMod(II)I" _root_.pitfall.PitRemSignInt.floorMod

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignInt#rem(II)I" _root_.pitfall.PitRemSignInt.rem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignInt#remByNegThree(I)I" _root_.pitfall.PitRemSignInt.remByNegThree

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignInt#remByThree(I)I" _root_.pitfall.PitRemSignInt.remByThree

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignInt#remNegSevenBy(I)I" _root_.pitfall.PitRemSignInt.remNegSevenBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignInt#remSevenBy(I)I" _root_.pitfall.PitRemSignInt.remSevenBy

-- tv-method: "pitfall.PitRemSignInt#divRemIdentity(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,op.imul,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignInt.divRemIdentity.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignInt#divRemIdentity(II)I" _root_.pitfall.PitRemSignInt.divRemIdentity [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignInt#floorMod(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignInt.floorMod.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignInt#floorMod(II)I" _root_.pitfall.PitRemSignInt.floorMod [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignInt#rem(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignInt.rem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignInt#rem(II)I" _root_.pitfall.PitRemSignInt.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignInt#remByNegThree(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignInt.remByNegThree.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignInt#remByNegThree(I)I" _root_.pitfall.PitRemSignInt.remByNegThree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignInt#remByThree(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignInt.remByThree.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignInt#remByThree(I)I" _root_.pitfall.PitRemSignInt.remByThree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignInt#remNegSevenBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignInt.remNegSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignInt#remNegSevenBy(I)I" _root_.pitfall.PitRemSignInt.remNegSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignInt#remSevenBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitRemSignInt.remSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignInt#remSevenBy(I)I" _root_.pitfall.PitRemSignInt.remSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
