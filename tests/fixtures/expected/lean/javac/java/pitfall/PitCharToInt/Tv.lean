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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToInt#assignToInt(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToInt#fillAndSum([CI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToInt#highConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToInt#lowConst()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToInt#maxOf(CC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToInt#sumWidened([C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToInt#ternaryZero(IC)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToInt#viaI2C(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToInt#widen(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitCharToInt#widenLong(C)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#assignToInt(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#fillAndSum([CI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#highConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#lowConst()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#maxOf(CC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#sumWidened([C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#ternaryZero(IC)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#viaI2C(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#widen(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#widenLong(C)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToInt#assignToInt(C)I"

achates_tv_active_leaf "active:pitfall.PitCharToInt#assignToInt(C)I:0" ["pitfall.PitCharToInt#assignToInt(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0") "pitfall.PitCharToInt#assignToInt(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToInt#assignToInt(C)I") (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToInt#assignToInt(C)I" (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToInt#assignToInt(C)I" (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToInt#assignToInt(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToInt#assignToInt(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToInt#assignToInt(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0") "pitfall.PitCharToInt#assignToInt(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#assignToInt(C)I:0") "pitfall.PitCharToInt#assignToInt(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToInt#assignToInt(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToInt#fillAndSum([CI)I"

achates_tv_active_leaf "active:pitfall.PitCharToInt#fillAndSum([CI)I:0" ["pitfall.PitCharToInt#fillAndSum([CI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0") "pitfall.PitCharToInt#fillAndSum([CI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToInt#fillAndSum([CI)I") (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToInt#fillAndSum([CI)I" (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToInt#fillAndSum([CI)I" (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToInt#fillAndSum([CI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToInt#fillAndSum([CI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToInt#fillAndSum([CI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0") "pitfall.PitCharToInt#fillAndSum([CI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#fillAndSum([CI)I:0") "pitfall.PitCharToInt#fillAndSum([CI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToInt#fillAndSum([CI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToInt#highConst()I"

achates_tv_active_leaf "active:pitfall.PitCharToInt#highConst()I:0" ["pitfall.PitCharToInt#highConst()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0") "pitfall.PitCharToInt#highConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToInt#highConst()I") (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0") (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToInt#highConst()I" (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToInt#highConst()I" (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToInt#highConst()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToInt#highConst()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToInt#highConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0") "pitfall.PitCharToInt#highConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0") (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#highConst()I:0") "pitfall.PitCharToInt#highConst()I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToInt#highConst()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToInt#lowConst()I"

achates_tv_active_leaf "active:pitfall.PitCharToInt#lowConst()I:0" ["pitfall.PitCharToInt#lowConst()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0") "pitfall.PitCharToInt#lowConst()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToInt#lowConst()I") (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0") (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToInt#lowConst()I" (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToInt#lowConst()I" (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToInt#lowConst()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToInt#lowConst()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToInt#lowConst()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0") "pitfall.PitCharToInt#lowConst()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0") (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#lowConst()I:0") "pitfall.PitCharToInt#lowConst()I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToInt#lowConst()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToInt#maxOf(CC)I"

achates_tv_active_leaf "active:pitfall.PitCharToInt#maxOf(CC)I:0" ["pitfall.PitCharToInt#maxOf(CC)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0") "pitfall.PitCharToInt#maxOf(CC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToInt#maxOf(CC)I") (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToInt#maxOf(CC)I" (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToInt#maxOf(CC)I" (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToInt#maxOf(CC)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToInt#maxOf(CC)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToInt#maxOf(CC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0") "pitfall.PitCharToInt#maxOf(CC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#maxOf(CC)I:0") "pitfall.PitCharToInt#maxOf(CC)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToInt#maxOf(CC)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToInt#sumWidened([C)I"

achates_tv_active_leaf "active:pitfall.PitCharToInt#sumWidened([C)I:0" ["pitfall.PitCharToInt#sumWidened([C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0") "pitfall.PitCharToInt#sumWidened([C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToInt#sumWidened([C)I") (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToInt#sumWidened([C)I" (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToInt#sumWidened([C)I" (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToInt#sumWidened([C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToInt#sumWidened([C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToInt#sumWidened([C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0") "pitfall.PitCharToInt#sumWidened([C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#sumWidened([C)I:0") "pitfall.PitCharToInt#sumWidened([C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToInt#sumWidened([C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToInt#ternaryZero(IC)I"

achates_tv_active_leaf "active:pitfall.PitCharToInt#ternaryZero(IC)I:0" ["pitfall.PitCharToInt#ternaryZero(IC)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0") "pitfall.PitCharToInt#ternaryZero(IC)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToInt#ternaryZero(IC)I") (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToInt#ternaryZero(IC)I" (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToInt#ternaryZero(IC)I" (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToInt#ternaryZero(IC)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToInt#ternaryZero(IC)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToInt#ternaryZero(IC)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0") "pitfall.PitCharToInt#ternaryZero(IC)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#ternaryZero(IC)I:0") "pitfall.PitCharToInt#ternaryZero(IC)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToInt#ternaryZero(IC)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToInt#viaI2C(I)I"

achates_tv_active_leaf "active:pitfall.PitCharToInt#viaI2C(I)I:0" ["pitfall.PitCharToInt#viaI2C(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0") "pitfall.PitCharToInt#viaI2C(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToInt#viaI2C(I)I") (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToInt#viaI2C(I)I" (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToInt#viaI2C(I)I" (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToInt#viaI2C(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToInt#viaI2C(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToInt#viaI2C(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0") "pitfall.PitCharToInt#viaI2C(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#viaI2C(I)I:0") "pitfall.PitCharToInt#viaI2C(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToInt#viaI2C(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToInt#widen(C)I"

achates_tv_active_leaf "active:pitfall.PitCharToInt#widen(C)I:0" ["pitfall.PitCharToInt#widen(C)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0") "pitfall.PitCharToInt#widen(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToInt#widen(C)I") (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToInt#widen(C)I" (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToInt#widen(C)I" (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToInt#widen(C)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToInt#widen(C)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToInt#widen(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0") "pitfall.PitCharToInt#widen(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0") (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#widen(C)I:0") "pitfall.PitCharToInt#widen(C)I"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToInt#widen(C)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitCharToInt#widenLong(C)J"

achates_tv_active_leaf "active:pitfall.PitCharToInt#widenLong(C)J:0" ["pitfall.PitCharToInt#widenLong(C)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0") "pitfall.PitCharToInt#widenLong(C)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitCharToInt#widenLong(C)J") (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0") (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitCharToInt#widenLong(C)J" (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitCharToInt#widenLong(C)J" (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitCharToInt#widenLong(C)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitCharToInt#widenLong(C)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitCharToInt#widenLong(C)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0") "pitfall.PitCharToInt#widenLong(C)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0") (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitCharToInt#widenLong(C)J:0") "pitfall.PitCharToInt#widenLong(C)J"

achates_tv_words _root_.Ir.doc "pitfall.PitCharToInt#widenLong(C)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharToInt.fillAndSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharToInt.fillAndSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharToInt.fillAndSum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharToInt.fillAndSum.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharToInt.fillAndSum.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharToInt.fillAndSum.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharToInt.sumWidened.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitCharToInt.sumWidened.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitCharToInt.sumWidened.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToInt#assignToInt(C)I" _root_.pitfall.PitCharToInt.assignToInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToInt#fillAndSum([CI)I" _root_.pitfall.PitCharToInt.fillAndSum

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToInt#highConst()I" _root_.pitfall.PitCharToInt.highConst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToInt#lowConst()I" _root_.pitfall.PitCharToInt.lowConst

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToInt#maxOf(CC)I" _root_.pitfall.PitCharToInt.maxOf

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToInt#sumWidened([C)I" _root_.pitfall.PitCharToInt.sumWidened

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToInt#ternaryZero(IC)I" _root_.pitfall.PitCharToInt.ternaryZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToInt#viaI2C(I)I" _root_.pitfall.PitCharToInt.viaI2C

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToInt#widen(C)I" _root_.pitfall.PitCharToInt.widen

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitCharToInt#widenLong(C)J" _root_.pitfall.PitCharToInt.widenLong

-- tv-method: "pitfall.PitCharToInt#assignToInt(C)I"
-- tv-kinds: expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharToInt.assignToInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToInt#assignToInt(C)I" _root_.pitfall.PitCharToInt.assignToInt [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#fillAndSum([CI)I" _root_.pitfall.PitCharToInt.fillAndSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#fillAndSum([CI)I" _root_.pitfall.PitCharToInt.fillAndSum _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharToInt#fillAndSum([CI)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2c,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.C,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitCharToInt.fillAndSum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToInt#fillAndSum([CI)I" _root_.pitfall.PitCharToInt.fillAndSum [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToInt#highConst()I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCharToInt.highConst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToInt#highConst()I" _root_.pitfall.PitCharToInt.highConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToInt#lowConst()I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCharToInt.lowConst.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToInt#lowConst()I" _root_.pitfall.PitCharToInt.lowConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToInt#maxOf(CC)I"
-- tv-kinds: cond.cmp,expr.conv,expr.load,op.icmple,op.ofChar,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharToInt.maxOf.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToInt#maxOf(CC)I" _root_.pitfall.PitCharToInt.maxOf [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#sumWidened([C)I" _root_.pitfall.PitCharToInt.sumWidened _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitCharToInt#sumWidened([C)I" _root_.pitfall.PitCharToInt.sumWidened _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitCharToInt#sumWidened([C)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.C,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitCharToInt.sumWidened.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToInt#sumWidened([C)I" _root_.pitfall.PitCharToInt.sumWidened [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToInt#ternaryZero(IC)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofChar,place.local,stmt.assign,stmt.if,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharToInt.ternaryZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToInt#ternaryZero(IC)I" _root_.pitfall.PitCharToInt.ternaryZero [] [(.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToInt#viaI2C(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitCharToInt.viaI2C.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToInt#viaI2C(I)I" _root_.pitfall.PitCharToInt.viaI2C [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToInt#widen(C)I"
-- tv-kinds: expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I
-- tv-covered: yes
theorem pitfall.PitCharToInt.widen.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToInt#widen(C)I" _root_.pitfall.PitCharToInt.widen [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitCharToInt#widenLong(C)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.ofChar,place.local,stmt.assign,stmt.return,type.C,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitCharToInt.widenLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitCharToInt#widenLong(C)J" _root_.pitfall.PitCharToInt.widenLong [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
