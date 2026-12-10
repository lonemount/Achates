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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#addM128(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#dec1(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#decM128(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#inc1(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#inc127(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#incWithLong(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#onLocal(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#postPre(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#postThenRead(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#postValue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#preThenRead(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#preValue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#repeated(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#sub127(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#twoCounters(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIinc#upAndDown(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#addM128(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#dec1(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#decM128(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#inc1(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#inc127(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#incWithLong(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#onLocal(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#postPre(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#postThenRead(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#postValue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#preThenRead(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#preValue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#repeated(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#sub127(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#twoCounters(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIinc#upAndDown(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#addM128(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#addM128(I)I:0" ["spec.LocalsIinc#addM128(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0") "spec.LocalsIinc#addM128(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#addM128(I)I") (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#addM128(I)I" (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#addM128(I)I" (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#addM128(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#addM128(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#addM128(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0") "spec.LocalsIinc#addM128(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#addM128(I)I:0") "spec.LocalsIinc#addM128(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#addM128(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#dec1(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#dec1(I)I:0" ["spec.LocalsIinc#dec1(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0") "spec.LocalsIinc#dec1(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#dec1(I)I") (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#dec1(I)I" (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#dec1(I)I" (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#dec1(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#dec1(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#dec1(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0") "spec.LocalsIinc#dec1(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#dec1(I)I:0") "spec.LocalsIinc#dec1(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#dec1(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#decM128(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#decM128(I)I:0" ["spec.LocalsIinc#decM128(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0") "spec.LocalsIinc#decM128(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#decM128(I)I") (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#decM128(I)I" (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#decM128(I)I" (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#decM128(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#decM128(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#decM128(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0") "spec.LocalsIinc#decM128(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#decM128(I)I:0") "spec.LocalsIinc#decM128(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#decM128(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#inc1(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#inc1(I)I:0" ["spec.LocalsIinc#inc1(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0") "spec.LocalsIinc#inc1(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#inc1(I)I") (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#inc1(I)I" (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#inc1(I)I" (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#inc1(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#inc1(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#inc1(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0") "spec.LocalsIinc#inc1(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#inc1(I)I:0") "spec.LocalsIinc#inc1(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#inc1(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#inc127(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#inc127(I)I:0" ["spec.LocalsIinc#inc127(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0") "spec.LocalsIinc#inc127(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#inc127(I)I") (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#inc127(I)I" (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#inc127(I)I" (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#inc127(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#inc127(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#inc127(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0") "spec.LocalsIinc#inc127(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#inc127(I)I:0") "spec.LocalsIinc#inc127(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#inc127(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#incWithLong(JI)J"

achates_tv_active_leaf "active:spec.LocalsIinc#incWithLong(JI)J:0" ["spec.LocalsIinc#incWithLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0") "spec.LocalsIinc#incWithLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#incWithLong(JI)J") (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0") (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#incWithLong(JI)J" (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#incWithLong(JI)J" (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#incWithLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#incWithLong(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#incWithLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0") "spec.LocalsIinc#incWithLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0") (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#incWithLong(JI)J:0") "spec.LocalsIinc#incWithLong(JI)J"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#incWithLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#onLocal(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#onLocal(I)I:0" ["spec.LocalsIinc#onLocal(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0") "spec.LocalsIinc#onLocal(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#onLocal(I)I") (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#onLocal(I)I" (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#onLocal(I)I" (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#onLocal(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#onLocal(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#onLocal(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0") "spec.LocalsIinc#onLocal(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#onLocal(I)I:0") "spec.LocalsIinc#onLocal(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#onLocal(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#postPre(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#postPre(I)I:0" ["spec.LocalsIinc#postPre(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0") "spec.LocalsIinc#postPre(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#postPre(I)I") (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#postPre(I)I" (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#postPre(I)I" (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#postPre(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#postPre(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#postPre(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0") "spec.LocalsIinc#postPre(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postPre(I)I:0") "spec.LocalsIinc#postPre(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#postPre(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#postThenRead(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#postThenRead(I)I:0" ["spec.LocalsIinc#postThenRead(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0") "spec.LocalsIinc#postThenRead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#postThenRead(I)I") (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#postThenRead(I)I" (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#postThenRead(I)I" (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#postThenRead(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#postThenRead(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#postThenRead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0") "spec.LocalsIinc#postThenRead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postThenRead(I)I:0") "spec.LocalsIinc#postThenRead(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#postThenRead(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#postValue(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#postValue(I)I:0" ["spec.LocalsIinc#postValue(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0") "spec.LocalsIinc#postValue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#postValue(I)I") (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#postValue(I)I" (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#postValue(I)I" (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#postValue(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#postValue(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#postValue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0") "spec.LocalsIinc#postValue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#postValue(I)I:0") "spec.LocalsIinc#postValue(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#postValue(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#preThenRead(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#preThenRead(I)I:0" ["spec.LocalsIinc#preThenRead(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0") "spec.LocalsIinc#preThenRead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#preThenRead(I)I") (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#preThenRead(I)I" (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#preThenRead(I)I" (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#preThenRead(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#preThenRead(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#preThenRead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0") "spec.LocalsIinc#preThenRead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#preThenRead(I)I:0") "spec.LocalsIinc#preThenRead(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#preThenRead(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#preValue(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#preValue(I)I:0" ["spec.LocalsIinc#preValue(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0") "spec.LocalsIinc#preValue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#preValue(I)I") (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#preValue(I)I" (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#preValue(I)I" (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#preValue(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#preValue(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#preValue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0") "spec.LocalsIinc#preValue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#preValue(I)I:0") "spec.LocalsIinc#preValue(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#preValue(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#repeated(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#repeated(I)I:0" ["spec.LocalsIinc#repeated(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0") "spec.LocalsIinc#repeated(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#repeated(I)I") (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#repeated(I)I" (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#repeated(I)I" (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#repeated(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#repeated(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#repeated(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0") "spec.LocalsIinc#repeated(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#repeated(I)I:0") "spec.LocalsIinc#repeated(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#repeated(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#sub127(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#sub127(I)I:0" ["spec.LocalsIinc#sub127(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0") "spec.LocalsIinc#sub127(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#sub127(I)I") (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#sub127(I)I" (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#sub127(I)I" (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#sub127(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#sub127(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#sub127(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0") "spec.LocalsIinc#sub127(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#sub127(I)I:0") "spec.LocalsIinc#sub127(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#sub127(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#twoCounters(II)I"

achates_tv_active_leaf "active:spec.LocalsIinc#twoCounters(II)I:0" ["spec.LocalsIinc#twoCounters(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0") "spec.LocalsIinc#twoCounters(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#twoCounters(II)I") (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0") (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#twoCounters(II)I" (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#twoCounters(II)I" (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#twoCounters(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#twoCounters(II)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#twoCounters(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0") "spec.LocalsIinc#twoCounters(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0") (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#twoCounters(II)I:0") "spec.LocalsIinc#twoCounters(II)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#twoCounters(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIinc#upAndDown(I)I"

achates_tv_active_leaf "active:spec.LocalsIinc#upAndDown(I)I:0" ["spec.LocalsIinc#upAndDown(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0") "spec.LocalsIinc#upAndDown(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIinc#upAndDown(I)I") (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIinc#upAndDown(I)I" (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIinc#upAndDown(I)I" (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIinc#upAndDown(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIinc#upAndDown(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIinc#upAndDown(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0") "spec.LocalsIinc#upAndDown(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0") (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIinc#upAndDown(I)I:0") "spec.LocalsIinc#upAndDown(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIinc#upAndDown(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#addM128(I)I" _root_.spec.LocalsIinc.addM128

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#dec1(I)I" _root_.spec.LocalsIinc.dec1

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#decM128(I)I" _root_.spec.LocalsIinc.decM128

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#inc1(I)I" _root_.spec.LocalsIinc.inc1

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#inc127(I)I" _root_.spec.LocalsIinc.inc127

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#incWithLong(JI)J" _root_.spec.LocalsIinc.incWithLong

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#onLocal(I)I" _root_.spec.LocalsIinc.onLocal

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#postPre(I)I" _root_.spec.LocalsIinc.postPre

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#postThenRead(I)I" _root_.spec.LocalsIinc.postThenRead

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#postValue(I)I" _root_.spec.LocalsIinc.postValue

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#preThenRead(I)I" _root_.spec.LocalsIinc.preThenRead

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#preValue(I)I" _root_.spec.LocalsIinc.preValue

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#repeated(I)I" _root_.spec.LocalsIinc.repeated

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#sub127(I)I" _root_.spec.LocalsIinc.sub127

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#twoCounters(II)I" _root_.spec.LocalsIinc.twoCounters

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIinc#upAndDown(I)I" _root_.spec.LocalsIinc.upAndDown

-- tv-method: "spec.LocalsIinc#addM128(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.addM128.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#addM128(I)I" _root_.spec.LocalsIinc.addM128 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#dec1(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.dec1.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#dec1(I)I" _root_.spec.LocalsIinc.dec1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#decM128(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.decM128.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#decM128(I)I" _root_.spec.LocalsIinc.decM128 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#inc1(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.inc1.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#inc1(I)I" _root_.spec.LocalsIinc.inc1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#inc127(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.inc127.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#inc127(I)I" _root_.spec.LocalsIinc.inc127 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#incWithLong(JI)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LocalsIinc.incWithLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#incWithLong(JI)J" _root_.spec.LocalsIinc.incWithLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#onLocal(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.onLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#onLocal(I)I" _root_.spec.LocalsIinc.onLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#postPre(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.postPre.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#postPre(I)I" _root_.spec.LocalsIinc.postPre [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#postThenRead(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.postThenRead.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#postThenRead(I)I" _root_.spec.LocalsIinc.postThenRead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#postValue(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.postValue.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#postValue(I)I" _root_.spec.LocalsIinc.postValue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#preThenRead(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.preThenRead.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#preThenRead(I)I" _root_.spec.LocalsIinc.preThenRead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#preValue(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.preValue.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#preValue(I)I" _root_.spec.LocalsIinc.preValue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#repeated(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.repeated.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#repeated(I)I" _root_.spec.LocalsIinc.repeated [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#sub127(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.sub127.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#sub127(I)I" _root_.spec.LocalsIinc.sub127 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#twoCounters(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.twoCounters.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#twoCounters(II)I" _root_.spec.LocalsIinc.twoCounters [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIinc#upAndDown(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIinc.upAndDown.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIinc#upAndDown(I)I" _root_.spec.LocalsIinc.upAndDown [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
