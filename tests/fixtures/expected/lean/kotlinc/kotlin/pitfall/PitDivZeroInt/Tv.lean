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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroIntKt#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroIntKt#divByZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroIntKt#rem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroIntKt#remByZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroIntKt#zeroDiv(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroIntKt#zeroRem(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroIntKt#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroIntKt#divByZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroIntKt#rem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroIntKt#remByZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroIntKt#zeroDiv(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroIntKt#zeroRem(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroIntKt#div(II)I"

achates_tv_active_leaf "active:pitfall.PitDivZeroIntKt#div(II)I:0" ["pitfall.PitDivZeroIntKt#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0") "pitfall.PitDivZeroIntKt#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroIntKt#div(II)I") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroIntKt#div(II)I" (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroIntKt#div(II)I" (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroIntKt#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroIntKt#div(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroIntKt#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0") "pitfall.PitDivZeroIntKt#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#div(II)I:0") "pitfall.PitDivZeroIntKt#div(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroIntKt#div(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroIntKt#divByZero(I)I"

achates_tv_active_leaf "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0" ["pitfall.PitDivZeroIntKt#divByZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0") "pitfall.PitDivZeroIntKt#divByZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroIntKt#divByZero(I)I") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroIntKt#divByZero(I)I" (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroIntKt#divByZero(I)I" (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroIntKt#divByZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroIntKt#divByZero(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroIntKt#divByZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0") "pitfall.PitDivZeroIntKt#divByZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#divByZero(I)I:0") "pitfall.PitDivZeroIntKt#divByZero(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroIntKt#divByZero(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroIntKt#rem(II)I"

achates_tv_active_leaf "active:pitfall.PitDivZeroIntKt#rem(II)I:0" ["pitfall.PitDivZeroIntKt#rem(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0") "pitfall.PitDivZeroIntKt#rem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroIntKt#rem(II)I") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroIntKt#rem(II)I" (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroIntKt#rem(II)I" (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroIntKt#rem(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroIntKt#rem(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroIntKt#rem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0") "pitfall.PitDivZeroIntKt#rem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#rem(II)I:0") "pitfall.PitDivZeroIntKt#rem(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroIntKt#rem(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroIntKt#remByZero(I)I"

achates_tv_active_leaf "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0" ["pitfall.PitDivZeroIntKt#remByZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0") "pitfall.PitDivZeroIntKt#remByZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroIntKt#remByZero(I)I") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroIntKt#remByZero(I)I" (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroIntKt#remByZero(I)I" (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroIntKt#remByZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroIntKt#remByZero(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroIntKt#remByZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0") "pitfall.PitDivZeroIntKt#remByZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#remByZero(I)I:0") "pitfall.PitDivZeroIntKt#remByZero(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroIntKt#remByZero(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroDiv(I)I"

achates_tv_active_leaf "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0" ["pitfall.PitDivZeroIntKt#zeroDiv(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0") "pitfall.PitDivZeroIntKt#zeroDiv(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroDiv(I)I") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroDiv(I)I" (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroDiv(I)I" (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroDiv(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroDiv(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroDiv(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0") "pitfall.PitDivZeroIntKt#zeroDiv(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroDiv(I)I:0") "pitfall.PitDivZeroIntKt#zeroDiv(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroDiv(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroRem(I)I"

achates_tv_active_leaf "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0" ["pitfall.PitDivZeroIntKt#zeroRem(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0") "pitfall.PitDivZeroIntKt#zeroRem(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroRem(I)I") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroRem(I)I" (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroRem(I)I" (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroRem(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroRem(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroRem(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0") "pitfall.PitDivZeroIntKt#zeroRem(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroIntKt#zeroRem(I)I:0") "pitfall.PitDivZeroIntKt#zeroRem(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroRem(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroIntKt#div(II)I" _root_.pitfall.PitDivZeroIntKt.div

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroIntKt#divByZero(I)I" _root_.pitfall.PitDivZeroIntKt.divByZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroIntKt#rem(II)I" _root_.pitfall.PitDivZeroIntKt.rem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroIntKt#remByZero(I)I" _root_.pitfall.PitDivZeroIntKt.remByZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroDiv(I)I" _root_.pitfall.PitDivZeroIntKt.zeroDiv

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroRem(I)I" _root_.pitfall.PitDivZeroIntKt.zeroRem

-- tv-method: "pitfall.PitDivZeroIntKt#div(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivZeroIntKt.div.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroIntKt#div(II)I" _root_.pitfall.PitDivZeroIntKt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroIntKt#divByZero(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivZeroIntKt.divByZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroIntKt#divByZero(I)I" _root_.pitfall.PitDivZeroIntKt.divByZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroIntKt#rem(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivZeroIntKt.rem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroIntKt#rem(II)I" _root_.pitfall.PitDivZeroIntKt.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroIntKt#remByZero(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivZeroIntKt.remByZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroIntKt#remByZero(I)I" _root_.pitfall.PitDivZeroIntKt.remByZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroIntKt#zeroDiv(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivZeroIntKt.zeroDiv.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroDiv(I)I" _root_.pitfall.PitDivZeroIntKt.zeroDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroIntKt#zeroRem(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivZeroIntKt.zeroRem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroIntKt#zeroRem(I)I" _root_.pitfall.PitDivZeroIntKt.zeroRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
