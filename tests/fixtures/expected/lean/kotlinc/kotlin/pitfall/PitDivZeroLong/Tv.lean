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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroLongKt#div(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroLongKt#divByZero(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroLongKt#rem(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroLongKt#remByZero(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroLongKt#zeroDiv(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroLongKt#zeroRem(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroLongKt#div(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroLongKt#divByZero(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroLongKt#rem(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroLongKt#remByZero(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroLongKt#zeroDiv(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroLongKt#zeroRem(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroLongKt#div(JJ)J"

achates_tv_active_leaf "active:pitfall.PitDivZeroLongKt#div(JJ)J:0" ["pitfall.PitDivZeroLongKt#div(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0") "pitfall.PitDivZeroLongKt#div(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroLongKt#div(JJ)J") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroLongKt#div(JJ)J" (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroLongKt#div(JJ)J" (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroLongKt#div(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroLongKt#div(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroLongKt#div(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0") "pitfall.PitDivZeroLongKt#div(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#div(JJ)J:0") "pitfall.PitDivZeroLongKt#div(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroLongKt#div(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroLongKt#divByZero(J)J"

achates_tv_active_leaf "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0" ["pitfall.PitDivZeroLongKt#divByZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0") "pitfall.PitDivZeroLongKt#divByZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroLongKt#divByZero(J)J") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroLongKt#divByZero(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroLongKt#divByZero(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroLongKt#divByZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroLongKt#divByZero(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroLongKt#divByZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0") "pitfall.PitDivZeroLongKt#divByZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#divByZero(J)J:0") "pitfall.PitDivZeroLongKt#divByZero(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroLongKt#divByZero(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroLongKt#rem(JJ)J"

achates_tv_active_leaf "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0" ["pitfall.PitDivZeroLongKt#rem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0") "pitfall.PitDivZeroLongKt#rem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroLongKt#rem(JJ)J") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroLongKt#rem(JJ)J" (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroLongKt#rem(JJ)J" (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroLongKt#rem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroLongKt#rem(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroLongKt#rem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0") "pitfall.PitDivZeroLongKt#rem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#rem(JJ)J:0") "pitfall.PitDivZeroLongKt#rem(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroLongKt#rem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroLongKt#remByZero(J)J"

achates_tv_active_leaf "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0" ["pitfall.PitDivZeroLongKt#remByZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0") "pitfall.PitDivZeroLongKt#remByZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroLongKt#remByZero(J)J") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroLongKt#remByZero(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroLongKt#remByZero(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroLongKt#remByZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroLongKt#remByZero(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroLongKt#remByZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0") "pitfall.PitDivZeroLongKt#remByZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#remByZero(J)J:0") "pitfall.PitDivZeroLongKt#remByZero(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroLongKt#remByZero(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroDiv(J)J"

achates_tv_active_leaf "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0" ["pitfall.PitDivZeroLongKt#zeroDiv(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0") "pitfall.PitDivZeroLongKt#zeroDiv(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroDiv(J)J") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroDiv(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroDiv(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroDiv(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroDiv(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroDiv(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0") "pitfall.PitDivZeroLongKt#zeroDiv(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroDiv(J)J:0") "pitfall.PitDivZeroLongKt#zeroDiv(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroDiv(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroRem(J)J"

achates_tv_active_leaf "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0" ["pitfall.PitDivZeroLongKt#zeroRem(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0") "pitfall.PitDivZeroLongKt#zeroRem(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroRem(J)J") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroRem(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroRem(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroRem(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroRem(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroRem(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0") "pitfall.PitDivZeroLongKt#zeroRem(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLongKt#zeroRem(J)J:0") "pitfall.PitDivZeroLongKt#zeroRem(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroRem(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroLongKt#div(JJ)J" _root_.pitfall.PitDivZeroLongKt.div

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroLongKt#divByZero(J)J" _root_.pitfall.PitDivZeroLongKt.divByZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroLongKt#rem(JJ)J" _root_.pitfall.PitDivZeroLongKt.rem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroLongKt#remByZero(J)J" _root_.pitfall.PitDivZeroLongKt.remByZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroDiv(J)J" _root_.pitfall.PitDivZeroLongKt.zeroDiv

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroRem(J)J" _root_.pitfall.PitDivZeroLongKt.zeroRem

-- tv-method: "pitfall.PitDivZeroLongKt#div(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivZeroLongKt.div.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroLongKt#div(JJ)J" _root_.pitfall.PitDivZeroLongKt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroLongKt#divByZero(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivZeroLongKt.divByZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroLongKt#divByZero(J)J" _root_.pitfall.PitDivZeroLongKt.divByZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroLongKt#rem(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivZeroLongKt.rem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroLongKt#rem(JJ)J" _root_.pitfall.PitDivZeroLongKt.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroLongKt#remByZero(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivZeroLongKt.remByZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroLongKt#remByZero(J)J" _root_.pitfall.PitDivZeroLongKt.remByZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroLongKt#zeroDiv(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivZeroLongKt.zeroDiv.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroDiv(J)J" _root_.pitfall.PitDivZeroLongKt.zeroDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroLongKt#zeroRem(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivZeroLongKt.zeroRem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroLongKt#zeroRem(J)J" _root_.pitfall.PitDivZeroLongKt.zeroRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
