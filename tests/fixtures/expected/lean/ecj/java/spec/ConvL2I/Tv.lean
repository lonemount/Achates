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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvL2I#highWord(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvL2I#highWordSigned(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvL2I#narrow(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvL2I#narrowConst(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvL2I#narrowMul(JI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvL2I#narrowSum(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvL2I#roundTrip(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvL2I#sumNarrow(JJ)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvL2I#highWord(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvL2I#highWordSigned(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvL2I#narrow(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvL2I#narrowConst(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvL2I#narrowMul(JI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvL2I#narrowSum(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvL2I#roundTrip(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvL2I#sumNarrow(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvL2I#highWord(J)I"

achates_tv_active_leaf "active:spec.ConvL2I#highWord(J)I:0" ["spec.ConvL2I#highWord(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0") "spec.ConvL2I#highWord(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvL2I#highWord(J)I") (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0") (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvL2I#highWord(J)I" (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvL2I#highWord(J)I" (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvL2I#highWord(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvL2I#highWord(J)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvL2I#highWord(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0") "spec.ConvL2I#highWord(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0") (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#highWord(J)I:0") "spec.ConvL2I#highWord(J)I"

achates_tv_words _root_.Ir.doc "spec.ConvL2I#highWord(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvL2I#highWordSigned(J)I"

achates_tv_active_leaf "active:spec.ConvL2I#highWordSigned(J)I:0" ["spec.ConvL2I#highWordSigned(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0") "spec.ConvL2I#highWordSigned(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvL2I#highWordSigned(J)I") (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0") (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvL2I#highWordSigned(J)I" (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvL2I#highWordSigned(J)I" (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvL2I#highWordSigned(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvL2I#highWordSigned(J)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvL2I#highWordSigned(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0") "spec.ConvL2I#highWordSigned(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0") (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#highWordSigned(J)I:0") "spec.ConvL2I#highWordSigned(J)I"

achates_tv_words _root_.Ir.doc "spec.ConvL2I#highWordSigned(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvL2I#narrow(J)I"

achates_tv_active_leaf "active:spec.ConvL2I#narrow(J)I:0" ["spec.ConvL2I#narrow(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0") "spec.ConvL2I#narrow(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvL2I#narrow(J)I") (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0") (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvL2I#narrow(J)I" (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvL2I#narrow(J)I" (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvL2I#narrow(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvL2I#narrow(J)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvL2I#narrow(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0") "spec.ConvL2I#narrow(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0") (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrow(J)I:0") "spec.ConvL2I#narrow(J)I"

achates_tv_words _root_.Ir.doc "spec.ConvL2I#narrow(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvL2I#narrowConst(J)I"

achates_tv_active_leaf "active:spec.ConvL2I#narrowConst(J)I:0" ["spec.ConvL2I#narrowConst(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0") "spec.ConvL2I#narrowConst(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvL2I#narrowConst(J)I") (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0") (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvL2I#narrowConst(J)I" (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvL2I#narrowConst(J)I" (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvL2I#narrowConst(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvL2I#narrowConst(J)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvL2I#narrowConst(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0") "spec.ConvL2I#narrowConst(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0") (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowConst(J)I:0") "spec.ConvL2I#narrowConst(J)I"

achates_tv_words _root_.Ir.doc "spec.ConvL2I#narrowConst(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvL2I#narrowMul(JI)I"

achates_tv_active_leaf "active:spec.ConvL2I#narrowMul(JI)I:0" ["spec.ConvL2I#narrowMul(JI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0") "spec.ConvL2I#narrowMul(JI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvL2I#narrowMul(JI)I") (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0") (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvL2I#narrowMul(JI)I" (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvL2I#narrowMul(JI)I" (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvL2I#narrowMul(JI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvL2I#narrowMul(JI)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvL2I#narrowMul(JI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0") "spec.ConvL2I#narrowMul(JI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0") (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowMul(JI)I:0") "spec.ConvL2I#narrowMul(JI)I"

achates_tv_words _root_.Ir.doc "spec.ConvL2I#narrowMul(JI)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvL2I#narrowSum(JJ)I"

achates_tv_active_leaf "active:spec.ConvL2I#narrowSum(JJ)I:0" ["spec.ConvL2I#narrowSum(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0") "spec.ConvL2I#narrowSum(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvL2I#narrowSum(JJ)I") (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0") (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvL2I#narrowSum(JJ)I" (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvL2I#narrowSum(JJ)I" (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvL2I#narrowSum(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvL2I#narrowSum(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvL2I#narrowSum(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0") "spec.ConvL2I#narrowSum(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0") (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#narrowSum(JJ)I:0") "spec.ConvL2I#narrowSum(JJ)I"

achates_tv_words _root_.Ir.doc "spec.ConvL2I#narrowSum(JJ)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvL2I#roundTrip(I)I"

achates_tv_active_leaf "active:spec.ConvL2I#roundTrip(I)I:0" ["spec.ConvL2I#roundTrip(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0") "spec.ConvL2I#roundTrip(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvL2I#roundTrip(I)I") (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0") (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvL2I#roundTrip(I)I" (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvL2I#roundTrip(I)I" (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvL2I#roundTrip(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvL2I#roundTrip(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvL2I#roundTrip(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0") "spec.ConvL2I#roundTrip(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0") (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#roundTrip(I)I:0") "spec.ConvL2I#roundTrip(I)I"

achates_tv_words _root_.Ir.doc "spec.ConvL2I#roundTrip(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ConvL2I#sumNarrow(JJ)I"

achates_tv_active_leaf "active:spec.ConvL2I#sumNarrow(JJ)I:0" ["spec.ConvL2I#sumNarrow(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0") "spec.ConvL2I#sumNarrow(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvL2I#sumNarrow(JJ)I") (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0") (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvL2I#sumNarrow(JJ)I" (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvL2I#sumNarrow(JJ)I" (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0")

achates_tv_reads _root_.Ir.doc "spec.ConvL2I#sumNarrow(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvL2I#sumNarrow(JJ)I"

achates_tv_route_record _root_.Ir.doc "spec.ConvL2I#sumNarrow(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0") "spec.ConvL2I#sumNarrow(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0") (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvL2I#sumNarrow(JJ)I:0") "spec.ConvL2I#sumNarrow(JJ)I"

achates_tv_words _root_.Ir.doc "spec.ConvL2I#sumNarrow(JJ)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvL2I#highWord(J)I" _root_.spec.ConvL2I.highWord

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvL2I#highWordSigned(J)I" _root_.spec.ConvL2I.highWordSigned

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvL2I#narrow(J)I" _root_.spec.ConvL2I.narrow

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvL2I#narrowConst(J)I" _root_.spec.ConvL2I.narrowConst

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvL2I#narrowMul(JI)I" _root_.spec.ConvL2I.narrowMul

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvL2I#narrowSum(JJ)I" _root_.spec.ConvL2I.narrowSum

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvL2I#roundTrip(I)I" _root_.spec.ConvL2I.roundTrip

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvL2I#sumNarrow(JJ)I" _root_.spec.ConvL2I.sumNarrow

-- tv-method: "spec.ConvL2I#highWord(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.lushr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvL2I.highWord.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvL2I#highWord(J)I" _root_.spec.ConvL2I.highWord [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvL2I#highWordSigned(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvL2I.highWordSigned.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvL2I#highWordSigned(J)I" _root_.spec.ConvL2I.highWordSigned [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvL2I#narrow(J)I"
-- tv-kinds: expr.conv,expr.load,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvL2I.narrow.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvL2I#narrow(J)I" _root_.spec.ConvL2I.narrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvL2I#narrowConst(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.lor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvL2I.narrowConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvL2I#narrowConst(J)I" _root_.spec.ConvL2I.narrowConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvL2I#narrowMul(JI)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.lmul,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvL2I.narrowMul.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvL2I#narrowMul(JI)I" _root_.spec.ConvL2I.narrowMul [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvL2I#narrowSum(JJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvL2I.narrowSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvL2I#narrowSum(JJ)I" _root_.spec.ConvL2I.narrowSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvL2I#roundTrip(I)I"
-- tv-kinds: expr.conv,expr.load,op.i2l,op.l2i,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ConvL2I.roundTrip.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvL2I#roundTrip(I)I" _root_.spec.ConvL2I.roundTrip [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvL2I#sumNarrow(JJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iadd,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvL2I.sumNarrow.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvL2I#sumNarrow(JJ)I" _root_.spec.ConvL2I.sumNarrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
