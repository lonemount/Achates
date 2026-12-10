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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivisionPop#dropAmongLive(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivisionPop#dropByZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivisionPop#dropInt(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivisionPop#dropLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivisionPop#dropMixed(JJI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivisionPop#dropPair(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivisionPop#dropRemInt(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesDropDivisionPop#dropRemLong(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivisionPop#dropAmongLive(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivisionPop#dropByZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivisionPop#dropInt(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivisionPop#dropLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivisionPop#dropMixed(JJI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivisionPop#dropPair(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivisionPop#dropRemInt(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesDropDivisionPop#dropRemLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivisionPop#dropAmongLive(II)I"

achates_tv_active_leaf "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0" ["spec.NamesDropDivisionPop#dropAmongLive(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0") "spec.NamesDropDivisionPop#dropAmongLive(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivisionPop#dropAmongLive(II)I") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivisionPop#dropAmongLive(II)I" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivisionPop#dropAmongLive(II)I" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropAmongLive(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropAmongLive(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivisionPop#dropAmongLive(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0") "spec.NamesDropDivisionPop#dropAmongLive(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropAmongLive(II)I:0") "spec.NamesDropDivisionPop#dropAmongLive(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivisionPop#dropAmongLive(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivisionPop#dropByZero(I)I"

achates_tv_active_leaf "active:spec.NamesDropDivisionPop#dropByZero(I)I:0" ["spec.NamesDropDivisionPop#dropByZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0") "spec.NamesDropDivisionPop#dropByZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivisionPop#dropByZero(I)I") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivisionPop#dropByZero(I)I" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivisionPop#dropByZero(I)I" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropByZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropByZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivisionPop#dropByZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0") "spec.NamesDropDivisionPop#dropByZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropByZero(I)I:0") "spec.NamesDropDivisionPop#dropByZero(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivisionPop#dropByZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivisionPop#dropInt(II)I"

achates_tv_active_leaf "active:spec.NamesDropDivisionPop#dropInt(II)I:0" ["spec.NamesDropDivisionPop#dropInt(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0") "spec.NamesDropDivisionPop#dropInt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivisionPop#dropInt(II)I") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivisionPop#dropInt(II)I" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivisionPop#dropInt(II)I" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropInt(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropInt(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivisionPop#dropInt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0") "spec.NamesDropDivisionPop#dropInt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropInt(II)I:0") "spec.NamesDropDivisionPop#dropInt(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivisionPop#dropInt(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivisionPop#dropLong(JJ)J"

achates_tv_active_leaf "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0" ["spec.NamesDropDivisionPop#dropLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0") "spec.NamesDropDivisionPop#dropLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivisionPop#dropLong(JJ)J") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivisionPop#dropLong(JJ)J" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivisionPop#dropLong(JJ)J" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivisionPop#dropLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0") "spec.NamesDropDivisionPop#dropLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropLong(JJ)J:0") "spec.NamesDropDivisionPop#dropLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivisionPop#dropLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivisionPop#dropMixed(JJI)I"

achates_tv_active_leaf "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0" ["spec.NamesDropDivisionPop#dropMixed(JJI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0") "spec.NamesDropDivisionPop#dropMixed(JJI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivisionPop#dropMixed(JJI)I") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivisionPop#dropMixed(JJI)I" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivisionPop#dropMixed(JJI)I" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropMixed(JJI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropMixed(JJI)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivisionPop#dropMixed(JJI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0") "spec.NamesDropDivisionPop#dropMixed(JJI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropMixed(JJI)I:0") "spec.NamesDropDivisionPop#dropMixed(JJI)I"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivisionPop#dropMixed(JJI)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivisionPop#dropPair(II)I"

achates_tv_active_leaf "active:spec.NamesDropDivisionPop#dropPair(II)I:0" ["spec.NamesDropDivisionPop#dropPair(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0") "spec.NamesDropDivisionPop#dropPair(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivisionPop#dropPair(II)I") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivisionPop#dropPair(II)I" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivisionPop#dropPair(II)I" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropPair(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropPair(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivisionPop#dropPair(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0") "spec.NamesDropDivisionPop#dropPair(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropPair(II)I:0") "spec.NamesDropDivisionPop#dropPair(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivisionPop#dropPair(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemInt(II)I"

achates_tv_active_leaf "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0" ["spec.NamesDropDivisionPop#dropRemInt(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0") "spec.NamesDropDivisionPop#dropRemInt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemInt(II)I") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemInt(II)I" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemInt(II)I" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemInt(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemInt(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemInt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0") "spec.NamesDropDivisionPop#dropRemInt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemInt(II)I:0") "spec.NamesDropDivisionPop#dropRemInt(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemInt(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemLong(JJ)J"

achates_tv_active_leaf "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0" ["spec.NamesDropDivisionPop#dropRemLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0") "spec.NamesDropDivisionPop#dropRemLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemLong(JJ)J") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemLong(JJ)J" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemLong(JJ)J" (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0") "spec.NamesDropDivisionPop#dropRemLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesDropDivisionPop#dropRemLong(JJ)J:0") "spec.NamesDropDivisionPop#dropRemLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemLong(JJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivisionPop#dropAmongLive(II)I" _root_.spec.NamesDropDivisionPop.dropAmongLive

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivisionPop#dropByZero(I)I" _root_.spec.NamesDropDivisionPop.dropByZero

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivisionPop#dropInt(II)I" _root_.spec.NamesDropDivisionPop.dropInt

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivisionPop#dropLong(JJ)J" _root_.spec.NamesDropDivisionPop.dropLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivisionPop#dropMixed(JJI)I" _root_.spec.NamesDropDivisionPop.dropMixed

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivisionPop#dropPair(II)I" _root_.spec.NamesDropDivisionPop.dropPair

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemInt(II)I" _root_.spec.NamesDropDivisionPop.dropRemInt

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemLong(JJ)J" _root_.spec.NamesDropDivisionPop.dropRemLong

-- tv-method: "spec.NamesDropDivisionPop#dropAmongLive(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDropDivisionPop.dropAmongLive.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivisionPop#dropAmongLive(II)I" _root_.spec.NamesDropDivisionPop.dropAmongLive [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivisionPop#dropByZero(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDropDivisionPop.dropByZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivisionPop#dropByZero(I)I" _root_.spec.NamesDropDivisionPop.dropByZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivisionPop#dropInt(II)I"
-- tv-kinds: expr.load,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDropDivisionPop.dropInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivisionPop#dropInt(II)I" _root_.spec.NamesDropDivisionPop.dropInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivisionPop#dropLong(JJ)J"
-- tv-kinds: expr.load,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesDropDivisionPop.dropLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivisionPop#dropLong(JJ)J" _root_.spec.NamesDropDivisionPop.dropLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivisionPop#dropMixed(JJI)I"
-- tv-kinds: expr.load,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.NamesDropDivisionPop.dropMixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivisionPop#dropMixed(JJI)I" _root_.spec.NamesDropDivisionPop.dropMixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivisionPop#dropPair(II)I"
-- tv-kinds: expr.load,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDropDivisionPop.dropPair.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivisionPop#dropPair(II)I" _root_.spec.NamesDropDivisionPop.dropPair [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivisionPop#dropRemInt(II)I"
-- tv-kinds: expr.load,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesDropDivisionPop.dropRemInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemInt(II)I" _root_.spec.NamesDropDivisionPop.dropRemInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesDropDivisionPop#dropRemLong(JJ)J"
-- tv-kinds: expr.load,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesDropDivisionPop.dropRemLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesDropDivisionPop#dropRemLong(JJ)J" _root_.spec.NamesDropDivisionPop.dropRemLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
