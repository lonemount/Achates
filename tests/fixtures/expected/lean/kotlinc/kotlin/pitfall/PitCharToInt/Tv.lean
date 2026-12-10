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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToIntKt#assignToInt(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToIntKt#fillAndSum([CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToIntKt#highConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToIntKt#lowConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToIntKt#maxOf(CC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToIntKt#sumWidened([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToIntKt#ternaryZero(IC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToIntKt#viaI2C(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToIntKt#widen(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToIntKt#widenLong(C)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#assignToInt(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#fillAndSum([CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#highConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#lowConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#maxOf(CC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#sumWidened([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#ternaryZero(IC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#viaI2C(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#widen(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#widenLong(C)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToIntKt#assignToInt(C)I"

achates_tv_active_leaf "active:pitfall.PitCharToIntKt#assignToInt(C)I:0" ["pitfall.PitCharToIntKt#assignToInt(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0") "pitfall.PitCharToIntKt#assignToInt(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToIntKt#assignToInt(C)I") (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToIntKt#assignToInt(C)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToIntKt#assignToInt(C)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToIntKt#assignToInt(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToIntKt#assignToInt(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToIntKt#assignToInt(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0") "pitfall.PitCharToIntKt#assignToInt(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#assignToInt(C)I:0") "pitfall.PitCharToIntKt#assignToInt(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToIntKt#assignToInt(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToIntKt#fillAndSum([CI)I"

achates_tv_active_leaf "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0" ["pitfall.PitCharToIntKt#fillAndSum([CI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0") "pitfall.PitCharToIntKt#fillAndSum([CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToIntKt#fillAndSum([CI)I") (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToIntKt#fillAndSum([CI)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToIntKt#fillAndSum([CI)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToIntKt#fillAndSum([CI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToIntKt#fillAndSum([CI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToIntKt#fillAndSum([CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0") "pitfall.PitCharToIntKt#fillAndSum([CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#fillAndSum([CI)I:0") "pitfall.PitCharToIntKt#fillAndSum([CI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToIntKt#fillAndSum([CI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToIntKt#highConst()I"

achates_tv_active_leaf "active:pitfall.PitCharToIntKt#highConst()I:0" ["pitfall.PitCharToIntKt#highConst()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0") "pitfall.PitCharToIntKt#highConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToIntKt#highConst()I") (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToIntKt#highConst()I" (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToIntKt#highConst()I" (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToIntKt#highConst()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToIntKt#highConst()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToIntKt#highConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0") "pitfall.PitCharToIntKt#highConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#highConst()I:0") "pitfall.PitCharToIntKt#highConst()I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToIntKt#highConst()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToIntKt#lowConst()I"

achates_tv_active_leaf "active:pitfall.PitCharToIntKt#lowConst()I:0" ["pitfall.PitCharToIntKt#lowConst()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0") "pitfall.PitCharToIntKt#lowConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToIntKt#lowConst()I") (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToIntKt#lowConst()I" (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToIntKt#lowConst()I" (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToIntKt#lowConst()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToIntKt#lowConst()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToIntKt#lowConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0") "pitfall.PitCharToIntKt#lowConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#lowConst()I:0") "pitfall.PitCharToIntKt#lowConst()I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToIntKt#lowConst()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToIntKt#maxOf(CC)I"

achates_tv_active_leaf "active:pitfall.PitCharToIntKt#maxOf(CC)I:0" ["pitfall.PitCharToIntKt#maxOf(CC)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0") "pitfall.PitCharToIntKt#maxOf(CC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToIntKt#maxOf(CC)I") (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToIntKt#maxOf(CC)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToIntKt#maxOf(CC)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToIntKt#maxOf(CC)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToIntKt#maxOf(CC)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToIntKt#maxOf(CC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0") "pitfall.PitCharToIntKt#maxOf(CC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#maxOf(CC)I:0") "pitfall.PitCharToIntKt#maxOf(CC)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToIntKt#maxOf(CC)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToIntKt#sumWidened([C)I"

achates_tv_active_leaf "active:pitfall.PitCharToIntKt#sumWidened([C)I:0" ["pitfall.PitCharToIntKt#sumWidened([C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0") "pitfall.PitCharToIntKt#sumWidened([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToIntKt#sumWidened([C)I") (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToIntKt#sumWidened([C)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToIntKt#sumWidened([C)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToIntKt#sumWidened([C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToIntKt#sumWidened([C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToIntKt#sumWidened([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0") "pitfall.PitCharToIntKt#sumWidened([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#sumWidened([C)I:0") "pitfall.PitCharToIntKt#sumWidened([C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToIntKt#sumWidened([C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToIntKt#ternaryZero(IC)I"

achates_tv_active_leaf "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0" ["pitfall.PitCharToIntKt#ternaryZero(IC)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0") "pitfall.PitCharToIntKt#ternaryZero(IC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToIntKt#ternaryZero(IC)I") (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToIntKt#ternaryZero(IC)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToIntKt#ternaryZero(IC)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToIntKt#ternaryZero(IC)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToIntKt#ternaryZero(IC)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToIntKt#ternaryZero(IC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0") "pitfall.PitCharToIntKt#ternaryZero(IC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#ternaryZero(IC)I:0") "pitfall.PitCharToIntKt#ternaryZero(IC)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToIntKt#ternaryZero(IC)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToIntKt#viaI2C(I)I"

achates_tv_active_leaf "active:pitfall.PitCharToIntKt#viaI2C(I)I:0" ["pitfall.PitCharToIntKt#viaI2C(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0") "pitfall.PitCharToIntKt#viaI2C(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToIntKt#viaI2C(I)I") (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToIntKt#viaI2C(I)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToIntKt#viaI2C(I)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToIntKt#viaI2C(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToIntKt#viaI2C(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToIntKt#viaI2C(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0") "pitfall.PitCharToIntKt#viaI2C(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#viaI2C(I)I:0") "pitfall.PitCharToIntKt#viaI2C(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToIntKt#viaI2C(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToIntKt#widen(C)I"

achates_tv_active_leaf "active:pitfall.PitCharToIntKt#widen(C)I:0" ["pitfall.PitCharToIntKt#widen(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0") "pitfall.PitCharToIntKt#widen(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToIntKt#widen(C)I") (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToIntKt#widen(C)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToIntKt#widen(C)I" (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToIntKt#widen(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToIntKt#widen(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToIntKt#widen(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0") "pitfall.PitCharToIntKt#widen(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#widen(C)I:0") "pitfall.PitCharToIntKt#widen(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToIntKt#widen(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToIntKt#widenLong(C)J"

achates_tv_active_leaf "active:pitfall.PitCharToIntKt#widenLong(C)J:0" ["pitfall.PitCharToIntKt#widenLong(C)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0") "pitfall.PitCharToIntKt#widenLong(C)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToIntKt#widenLong(C)J") (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToIntKt#widenLong(C)J" (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToIntKt#widenLong(C)J" (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToIntKt#widenLong(C)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToIntKt#widenLong(C)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToIntKt#widenLong(C)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0") "pitfall.PitCharToIntKt#widenLong(C)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0") (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToIntKt#widenLong(C)J:0") "pitfall.PitCharToIntKt#widenLong(C)J"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToIntKt#widenLong(C)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharToIntKt.fillAndSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharToIntKt.fillAndSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharToIntKt.fillAndSum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharToIntKt.fillAndSum.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharToIntKt.fillAndSum.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharToIntKt.fillAndSum.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharToIntKt.sumWidened.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharToIntKt.sumWidened.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharToIntKt.sumWidened.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToIntKt#assignToInt(C)I" _root_.pitfall.PitCharToIntKt.assignToInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToIntKt#fillAndSum([CI)I" _root_.pitfall.PitCharToIntKt.fillAndSum

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToIntKt#highConst()I" _root_.pitfall.PitCharToIntKt.highConst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToIntKt#lowConst()I" _root_.pitfall.PitCharToIntKt.lowConst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToIntKt#maxOf(CC)I" _root_.pitfall.PitCharToIntKt.maxOf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToIntKt#sumWidened([C)I" _root_.pitfall.PitCharToIntKt.sumWidened

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToIntKt#ternaryZero(IC)I" _root_.pitfall.PitCharToIntKt.ternaryZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToIntKt#viaI2C(I)I" _root_.pitfall.PitCharToIntKt.viaI2C

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToIntKt#widen(C)I" _root_.pitfall.PitCharToIntKt.widen

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToIntKt#widenLong(C)J" _root_.pitfall.PitCharToIntKt.widenLong

-- tv-method: "pitfall.PitCharToIntKt#assignToInt(C)I"
-- tv-kinds: expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharToIntKt.assignToInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToIntKt#assignToInt(C)I" _root_.pitfall.PitCharToIntKt.assignToInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#fillAndSum([CI)I" _root_.pitfall.PitCharToIntKt.fillAndSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#fillAndSum([CI)I" _root_.pitfall.PitCharToIntKt.fillAndSum _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharToIntKt#fillAndSum([CI)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.C,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitCharToIntKt.fillAndSum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToIntKt#fillAndSum([CI)I" _root_.pitfall.PitCharToIntKt.fillAndSum [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToIntKt#highConst()I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCharToIntKt.highConst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToIntKt#highConst()I" _root_.pitfall.PitCharToIntKt.highConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToIntKt#lowConst()I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCharToIntKt.lowConst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToIntKt#lowConst()I" _root_.pitfall.PitCharToIntKt.lowConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToIntKt#maxOf(CC)I"
-- tv-kinds: cond.cmp,expr.conv,expr.load,op.icmple,op.ofChar,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharToIntKt.maxOf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToIntKt#maxOf(CC)I" _root_.pitfall.PitCharToIntKt.maxOf [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#sumWidened([C)I" _root_.pitfall.PitCharToIntKt.sumWidened _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToIntKt#sumWidened([C)I" _root_.pitfall.PitCharToIntKt.sumWidened _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharToIntKt#sumWidened([C)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitCharToIntKt.sumWidened.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToIntKt#sumWidened([C)I" _root_.pitfall.PitCharToIntKt.sumWidened [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToIntKt#ternaryZero(IC)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofChar,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharToIntKt.ternaryZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToIntKt#ternaryZero(IC)I" _root_.pitfall.PitCharToIntKt.ternaryZero [] [(.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToIntKt#viaI2C(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCharToIntKt.viaI2C.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToIntKt#viaI2C(I)I" _root_.pitfall.PitCharToIntKt.viaI2C [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToIntKt#widen(C)I"
-- tv-kinds: expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharToIntKt.widen.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToIntKt#widen(C)I" _root_.pitfall.PitCharToIntKt.widen [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToIntKt#widenLong(C)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitCharToIntKt.widenLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToIntKt#widenLong(C)J" _root_.pitfall.PitCharToIntKt.widenLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
