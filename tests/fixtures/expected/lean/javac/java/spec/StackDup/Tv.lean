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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDup#assignValue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDup#assignValueL(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDup#chain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDup#chain3(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDup#chain3L(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDup#chainL(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDup#dupCompound(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDup#dupCompoundL(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDup#dupWiden(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDup#assignValue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDup#assignValueL(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDup#chain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDup#chain3(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDup#chain3L(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDup#chainL(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDup#dupCompound(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDup#dupCompoundL(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDup#dupWiden(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDup#assignValue(I)I"

achates_tv_active_leaf "active:spec.StackDup#assignValue(I)I:0" ["spec.StackDup#assignValue(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0") "spec.StackDup#assignValue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDup#assignValue(I)I") (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0") (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDup#assignValue(I)I" (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDup#assignValue(I)I" (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDup#assignValue(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDup#assignValue(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDup#assignValue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0") "spec.StackDup#assignValue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0") (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#assignValue(I)I:0") "spec.StackDup#assignValue(I)I"

achates_tv_words _root_.Ir.doc "spec.StackDup#assignValue(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDup#assignValueL(J)J"

achates_tv_active_leaf "active:spec.StackDup#assignValueL(J)J:0" ["spec.StackDup#assignValueL(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0") "spec.StackDup#assignValueL(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDup#assignValueL(J)J") (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0") (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDup#assignValueL(J)J" (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDup#assignValueL(J)J" (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDup#assignValueL(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDup#assignValueL(J)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDup#assignValueL(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0") "spec.StackDup#assignValueL(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0") (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#assignValueL(J)J:0") "spec.StackDup#assignValueL(J)J"

achates_tv_words _root_.Ir.doc "spec.StackDup#assignValueL(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDup#chain(I)I"

achates_tv_active_leaf "active:spec.StackDup#chain(I)I:0" ["spec.StackDup#chain(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDup#chain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDup#chain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDup#chain(I)I:0") "spec.StackDup#chain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDup#chain(I)I") (achates_tv_active% "active:spec.StackDup#chain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain(I)I:0") (achates_tv_active% "active:spec.StackDup#chain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDup#chain(I)I" (achates_tv_active% "active:spec.StackDup#chain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDup#chain(I)I" (achates_tv_active% "active:spec.StackDup#chain(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDup#chain(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDup#chain(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDup#chain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain(I)I:0") "spec.StackDup#chain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain(I)I:0") (achates_tv_active% "active:spec.StackDup#chain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain(I)I:0") "spec.StackDup#chain(I)I"

achates_tv_words _root_.Ir.doc "spec.StackDup#chain(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDup#chain3(I)I"

achates_tv_active_leaf "active:spec.StackDup#chain3(I)I:0" ["spec.StackDup#chain3(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDup#chain3(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDup#chain3(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDup#chain3(I)I:0") "spec.StackDup#chain3(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDup#chain3(I)I") (achates_tv_active% "active:spec.StackDup#chain3(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain3(I)I:0") (achates_tv_active% "active:spec.StackDup#chain3(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain3(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDup#chain3(I)I" (achates_tv_active% "active:spec.StackDup#chain3(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDup#chain3(I)I" (achates_tv_active% "active:spec.StackDup#chain3(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDup#chain3(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDup#chain3(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDup#chain3(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain3(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain3(I)I:0") "spec.StackDup#chain3(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain3(I)I:0") (achates_tv_active% "active:spec.StackDup#chain3(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain3(I)I:0") "spec.StackDup#chain3(I)I"

achates_tv_words _root_.Ir.doc "spec.StackDup#chain3(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDup#chain3L(J)J"

achates_tv_active_leaf "active:spec.StackDup#chain3L(J)J:0" ["spec.StackDup#chain3L(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0") "spec.StackDup#chain3L(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDup#chain3L(J)J") (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0") (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDup#chain3L(J)J" (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDup#chain3L(J)J" (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDup#chain3L(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDup#chain3L(J)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDup#chain3L(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0") "spec.StackDup#chain3L(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0") (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chain3L(J)J:0") "spec.StackDup#chain3L(J)J"

achates_tv_words _root_.Ir.doc "spec.StackDup#chain3L(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDup#chainL(J)J"

achates_tv_active_leaf "active:spec.StackDup#chainL(J)J:0" ["spec.StackDup#chainL(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDup#chainL(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDup#chainL(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDup#chainL(J)J:0") "spec.StackDup#chainL(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDup#chainL(J)J") (achates_tv_active% "active:spec.StackDup#chainL(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chainL(J)J:0") (achates_tv_active% "active:spec.StackDup#chainL(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chainL(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDup#chainL(J)J" (achates_tv_active% "active:spec.StackDup#chainL(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDup#chainL(J)J" (achates_tv_active% "active:spec.StackDup#chainL(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDup#chainL(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDup#chainL(J)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDup#chainL(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chainL(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chainL(J)J:0") "spec.StackDup#chainL(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chainL(J)J:0") (achates_tv_active% "active:spec.StackDup#chainL(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#chainL(J)J:0") "spec.StackDup#chainL(J)J"

achates_tv_words _root_.Ir.doc "spec.StackDup#chainL(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDup#dupCompound(I)I"

achates_tv_active_leaf "active:spec.StackDup#dupCompound(I)I:0" ["spec.StackDup#dupCompound(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0") "spec.StackDup#dupCompound(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDup#dupCompound(I)I") (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0") (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDup#dupCompound(I)I" (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDup#dupCompound(I)I" (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDup#dupCompound(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDup#dupCompound(I)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDup#dupCompound(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0") "spec.StackDup#dupCompound(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0") (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupCompound(I)I:0") "spec.StackDup#dupCompound(I)I"

achates_tv_words _root_.Ir.doc "spec.StackDup#dupCompound(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDup#dupCompoundL(J)J"

achates_tv_active_leaf "active:spec.StackDup#dupCompoundL(J)J:0" ["spec.StackDup#dupCompoundL(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0") "spec.StackDup#dupCompoundL(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDup#dupCompoundL(J)J") (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0") (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDup#dupCompoundL(J)J" (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDup#dupCompoundL(J)J" (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDup#dupCompoundL(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDup#dupCompoundL(J)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDup#dupCompoundL(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0") "spec.StackDup#dupCompoundL(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0") (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupCompoundL(J)J:0") "spec.StackDup#dupCompoundL(J)J"

achates_tv_words _root_.Ir.doc "spec.StackDup#dupCompoundL(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDup#dupWiden(I)J"

achates_tv_active_leaf "active:spec.StackDup#dupWiden(I)J:0" ["spec.StackDup#dupWiden(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0") "spec.StackDup#dupWiden(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDup#dupWiden(I)J") (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0") (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDup#dupWiden(I)J" (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDup#dupWiden(I)J" (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDup#dupWiden(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDup#dupWiden(I)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDup#dupWiden(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0") "spec.StackDup#dupWiden(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0") (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDup#dupWiden(I)J:0") "spec.StackDup#dupWiden(I)J"

achates_tv_words _root_.Ir.doc "spec.StackDup#dupWiden(I)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDup#assignValue(I)I" _root_.spec.StackDup.assignValue

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDup#assignValueL(J)J" _root_.spec.StackDup.assignValueL

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDup#chain(I)I" _root_.spec.StackDup.chain

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDup#chain3(I)I" _root_.spec.StackDup.chain3

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDup#chain3L(J)J" _root_.spec.StackDup.chain3L

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDup#chainL(J)J" _root_.spec.StackDup.chainL

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDup#dupCompound(I)I" _root_.spec.StackDup.dupCompound

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDup#dupCompoundL(J)J" _root_.spec.StackDup.dupCompoundL

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDup#dupWiden(I)J" _root_.spec.StackDup.dupWiden

-- tv-method: "spec.StackDup#assignValue(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackDup.assignValue.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDup#assignValue(I)I" _root_.spec.StackDup.assignValue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackDup#assignValueL(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.StackDup.assignValueL.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDup#assignValueL(J)J" _root_.spec.StackDup.assignValueL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackDup#chain(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackDup.chain.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDup#chain(I)I" _root_.spec.StackDup.chain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackDup#chain3(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackDup.chain3.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDup#chain3(I)I" _root_.spec.StackDup.chain3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackDup#chain3L(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.StackDup.chain3L.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDup#chain3L(J)J" _root_.spec.StackDup.chain3L [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackDup#chainL(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.StackDup.chainL.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDup#chainL(J)J" _root_.spec.StackDup.chainL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackDup#dupCompound(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.StackDup.dupCompound.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDup#dupCompound(I)I" _root_.spec.StackDup.dupCompound [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackDup#dupCompoundL(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.StackDup.dupCompoundL.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDup#dupCompoundL(J)J" _root_.spec.StackDup.dupCompoundL [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.StackDup#dupWiden(I)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.StackDup.dupWiden.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDup#dupWiden(I)J" _root_.spec.StackDup.dupWiden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
