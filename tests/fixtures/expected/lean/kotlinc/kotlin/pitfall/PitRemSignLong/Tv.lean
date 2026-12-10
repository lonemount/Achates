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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignLongKt#floorMod(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignLongKt#rem(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignLongKt#remByNegThree(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignLongKt#remByThree(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignLongKt#remNegSevenBy(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemSignLongKt#remSevenBy(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignLongKt#floorMod(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignLongKt#rem(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignLongKt#remByNegThree(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignLongKt#remByThree(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignLongKt#remNegSevenBy(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemSignLongKt#remSevenBy(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J"

achates_tv_active_leaf "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0" ["pitfall.PitRemSignLongKt#divRemIdentity(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0") "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J") (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0") "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#divRemIdentity(JJ)J:0") "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignLongKt#floorMod(JJ)J"

achates_tv_active_leaf "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0" ["pitfall.PitRemSignLongKt#floorMod(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0") "pitfall.PitRemSignLongKt#floorMod(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignLongKt#floorMod(JJ)J") (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignLongKt#floorMod(JJ)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignLongKt#floorMod(JJ)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#floorMod(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#floorMod(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignLongKt#floorMod(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0") "pitfall.PitRemSignLongKt#floorMod(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#floorMod(JJ)J:0") "pitfall.PitRemSignLongKt#floorMod(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignLongKt#floorMod(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignLongKt#rem(JJ)J"

achates_tv_active_leaf "active:pitfall.PitRemSignLongKt#rem(JJ)J:0" ["pitfall.PitRemSignLongKt#rem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0") "pitfall.PitRemSignLongKt#rem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignLongKt#rem(JJ)J") (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignLongKt#rem(JJ)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignLongKt#rem(JJ)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#rem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#rem(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignLongKt#rem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0") "pitfall.PitRemSignLongKt#rem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#rem(JJ)J:0") "pitfall.PitRemSignLongKt#rem(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignLongKt#rem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignLongKt#remByNegThree(J)J"

achates_tv_active_leaf "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0" ["pitfall.PitRemSignLongKt#remByNegThree(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0") "pitfall.PitRemSignLongKt#remByNegThree(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignLongKt#remByNegThree(J)J") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignLongKt#remByNegThree(J)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignLongKt#remByNegThree(J)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#remByNegThree(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#remByNegThree(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignLongKt#remByNegThree(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0") "pitfall.PitRemSignLongKt#remByNegThree(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByNegThree(J)J:0") "pitfall.PitRemSignLongKt#remByNegThree(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignLongKt#remByNegThree(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignLongKt#remByThree(J)J"

achates_tv_active_leaf "active:pitfall.PitRemSignLongKt#remByThree(J)J:0" ["pitfall.PitRemSignLongKt#remByThree(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0") "pitfall.PitRemSignLongKt#remByThree(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignLongKt#remByThree(J)J") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignLongKt#remByThree(J)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignLongKt#remByThree(J)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#remByThree(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#remByThree(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignLongKt#remByThree(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0") "pitfall.PitRemSignLongKt#remByThree(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remByThree(J)J:0") "pitfall.PitRemSignLongKt#remByThree(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignLongKt#remByThree(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignLongKt#remNegSevenBy(J)J"

achates_tv_active_leaf "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0" ["pitfall.PitRemSignLongKt#remNegSevenBy(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0") "pitfall.PitRemSignLongKt#remNegSevenBy(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignLongKt#remNegSevenBy(J)J") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignLongKt#remNegSevenBy(J)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignLongKt#remNegSevenBy(J)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#remNegSevenBy(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#remNegSevenBy(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignLongKt#remNegSevenBy(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0") "pitfall.PitRemSignLongKt#remNegSevenBy(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remNegSevenBy(J)J:0") "pitfall.PitRemSignLongKt#remNegSevenBy(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignLongKt#remNegSevenBy(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemSignLongKt#remSevenBy(J)J"

achates_tv_active_leaf "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0" ["pitfall.PitRemSignLongKt#remSevenBy(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0") "pitfall.PitRemSignLongKt#remSevenBy(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemSignLongKt#remSevenBy(J)J") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemSignLongKt#remSevenBy(J)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemSignLongKt#remSevenBy(J)J" (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#remSevenBy(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemSignLongKt#remSevenBy(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemSignLongKt#remSevenBy(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0") "pitfall.PitRemSignLongKt#remSevenBy(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemSignLongKt#remSevenBy(J)J:0") "pitfall.PitRemSignLongKt#remSevenBy(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitRemSignLongKt#remSevenBy(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J" _root_.pitfall.PitRemSignLongKt.divRemIdentity

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignLongKt#floorMod(JJ)J" _root_.pitfall.PitRemSignLongKt.floorMod

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignLongKt#rem(JJ)J" _root_.pitfall.PitRemSignLongKt.rem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignLongKt#remByNegThree(J)J" _root_.pitfall.PitRemSignLongKt.remByNegThree

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignLongKt#remByThree(J)J" _root_.pitfall.PitRemSignLongKt.remByThree

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignLongKt#remNegSevenBy(J)J" _root_.pitfall.PitRemSignLongKt.remNegSevenBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemSignLongKt#remSevenBy(J)J" _root_.pitfall.PitRemSignLongKt.remSevenBy

-- tv-method: "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,op.ldiv,op.lmul,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitRemSignLongKt.divRemIdentity.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignLongKt#divRemIdentity(JJ)J" _root_.pitfall.PitRemSignLongKt.divRemIdentity [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignLongKt#floorMod(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitRemSignLongKt.floorMod.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignLongKt#floorMod(JJ)J" _root_.pitfall.PitRemSignLongKt.floorMod [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignLongKt#rem(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitRemSignLongKt.rem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignLongKt#rem(JJ)J" _root_.pitfall.PitRemSignLongKt.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignLongKt#remByNegThree(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitRemSignLongKt.remByNegThree.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignLongKt#remByNegThree(J)J" _root_.pitfall.PitRemSignLongKt.remByNegThree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignLongKt#remByThree(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitRemSignLongKt.remByThree.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignLongKt#remByThree(J)J" _root_.pitfall.PitRemSignLongKt.remByThree [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignLongKt#remNegSevenBy(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitRemSignLongKt.remNegSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignLongKt#remNegSevenBy(J)J" _root_.pitfall.PitRemSignLongKt.remNegSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemSignLongKt#remSevenBy(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitRemSignLongKt.remSevenBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemSignLongKt#remSevenBy(J)J" _root_.pitfall.PitRemSignLongKt.remSevenBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
