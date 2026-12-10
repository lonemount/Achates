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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#addM128(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#dec1(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#decM128(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#inc1(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#inc127(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#incWithLong(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#onLocal(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#postPre(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#postThenRead(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#postValue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#preThenRead(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#preValue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#repeated(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#sub127(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#twoCounters(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIincKt#upAndDown(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#addM128(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#dec1(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#decM128(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#inc1(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#inc127(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#incWithLong(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#onLocal(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#postPre(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#postThenRead(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#postValue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#preThenRead(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#preValue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#repeated(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#sub127(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#twoCounters(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIincKt#upAndDown(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#addM128(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#addM128(I)I:0" ["spec.LocalsIincKt#addM128(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0") "spec.LocalsIincKt#addM128(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#addM128(I)I") (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#addM128(I)I" (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#addM128(I)I" (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#addM128(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#addM128(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#addM128(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0") "spec.LocalsIincKt#addM128(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#addM128(I)I:0") "spec.LocalsIincKt#addM128(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#addM128(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#dec1(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#dec1(I)I:0" ["spec.LocalsIincKt#dec1(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0") "spec.LocalsIincKt#dec1(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#dec1(I)I") (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#dec1(I)I" (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#dec1(I)I" (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#dec1(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#dec1(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#dec1(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0") "spec.LocalsIincKt#dec1(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#dec1(I)I:0") "spec.LocalsIincKt#dec1(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#dec1(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#decM128(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#decM128(I)I:0" ["spec.LocalsIincKt#decM128(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0") "spec.LocalsIincKt#decM128(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#decM128(I)I") (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#decM128(I)I" (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#decM128(I)I" (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#decM128(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#decM128(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#decM128(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0") "spec.LocalsIincKt#decM128(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#decM128(I)I:0") "spec.LocalsIincKt#decM128(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#decM128(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#inc1(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#inc1(I)I:0" ["spec.LocalsIincKt#inc1(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0") "spec.LocalsIincKt#inc1(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#inc1(I)I") (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#inc1(I)I" (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#inc1(I)I" (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#inc1(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#inc1(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#inc1(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0") "spec.LocalsIincKt#inc1(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#inc1(I)I:0") "spec.LocalsIincKt#inc1(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#inc1(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#inc127(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#inc127(I)I:0" ["spec.LocalsIincKt#inc127(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0") "spec.LocalsIincKt#inc127(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#inc127(I)I") (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#inc127(I)I" (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#inc127(I)I" (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#inc127(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#inc127(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#inc127(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0") "spec.LocalsIincKt#inc127(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#inc127(I)I:0") "spec.LocalsIincKt#inc127(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#inc127(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#incWithLong(JI)J"

achates_tv_active_leaf "active:spec.LocalsIincKt#incWithLong(JI)J:0" ["spec.LocalsIincKt#incWithLong(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0") "spec.LocalsIincKt#incWithLong(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#incWithLong(JI)J") (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0") (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#incWithLong(JI)J" (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#incWithLong(JI)J" (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#incWithLong(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#incWithLong(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#incWithLong(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0") "spec.LocalsIincKt#incWithLong(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0") (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#incWithLong(JI)J:0") "spec.LocalsIincKt#incWithLong(JI)J"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#incWithLong(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#onLocal(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#onLocal(I)I:0" ["spec.LocalsIincKt#onLocal(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0") "spec.LocalsIincKt#onLocal(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#onLocal(I)I") (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#onLocal(I)I" (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#onLocal(I)I" (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#onLocal(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#onLocal(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#onLocal(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0") "spec.LocalsIincKt#onLocal(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#onLocal(I)I:0") "spec.LocalsIincKt#onLocal(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#onLocal(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#postPre(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#postPre(I)I:0" ["spec.LocalsIincKt#postPre(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0") "spec.LocalsIincKt#postPre(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#postPre(I)I") (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#postPre(I)I" (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#postPre(I)I" (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#postPre(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#postPre(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#postPre(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0") "spec.LocalsIincKt#postPre(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postPre(I)I:0") "spec.LocalsIincKt#postPre(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#postPre(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#postThenRead(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#postThenRead(I)I:0" ["spec.LocalsIincKt#postThenRead(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0") "spec.LocalsIincKt#postThenRead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#postThenRead(I)I") (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#postThenRead(I)I" (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#postThenRead(I)I" (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#postThenRead(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#postThenRead(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#postThenRead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0") "spec.LocalsIincKt#postThenRead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postThenRead(I)I:0") "spec.LocalsIincKt#postThenRead(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#postThenRead(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#postValue(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#postValue(I)I:0" ["spec.LocalsIincKt#postValue(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0") "spec.LocalsIincKt#postValue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#postValue(I)I") (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#postValue(I)I" (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#postValue(I)I" (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#postValue(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#postValue(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#postValue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0") "spec.LocalsIincKt#postValue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#postValue(I)I:0") "spec.LocalsIincKt#postValue(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#postValue(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#preThenRead(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#preThenRead(I)I:0" ["spec.LocalsIincKt#preThenRead(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0") "spec.LocalsIincKt#preThenRead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#preThenRead(I)I") (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#preThenRead(I)I" (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#preThenRead(I)I" (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#preThenRead(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#preThenRead(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#preThenRead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0") "spec.LocalsIincKt#preThenRead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#preThenRead(I)I:0") "spec.LocalsIincKt#preThenRead(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#preThenRead(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#preValue(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#preValue(I)I:0" ["spec.LocalsIincKt#preValue(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0") "spec.LocalsIincKt#preValue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#preValue(I)I") (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#preValue(I)I" (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#preValue(I)I" (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#preValue(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#preValue(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#preValue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0") "spec.LocalsIincKt#preValue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#preValue(I)I:0") "spec.LocalsIincKt#preValue(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#preValue(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#repeated(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#repeated(I)I:0" ["spec.LocalsIincKt#repeated(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0") "spec.LocalsIincKt#repeated(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#repeated(I)I") (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#repeated(I)I" (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#repeated(I)I" (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#repeated(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#repeated(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#repeated(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0") "spec.LocalsIincKt#repeated(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#repeated(I)I:0") "spec.LocalsIincKt#repeated(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#repeated(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#sub127(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#sub127(I)I:0" ["spec.LocalsIincKt#sub127(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0") "spec.LocalsIincKt#sub127(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#sub127(I)I") (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#sub127(I)I" (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#sub127(I)I" (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#sub127(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#sub127(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#sub127(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0") "spec.LocalsIincKt#sub127(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#sub127(I)I:0") "spec.LocalsIincKt#sub127(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#sub127(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#twoCounters(II)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#twoCounters(II)I:0" ["spec.LocalsIincKt#twoCounters(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0") "spec.LocalsIincKt#twoCounters(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#twoCounters(II)I") (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0") (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#twoCounters(II)I" (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#twoCounters(II)I" (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#twoCounters(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#twoCounters(II)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#twoCounters(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0") "spec.LocalsIincKt#twoCounters(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0") (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#twoCounters(II)I:0") "spec.LocalsIincKt#twoCounters(II)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#twoCounters(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIincKt#upAndDown(I)I"

achates_tv_active_leaf "active:spec.LocalsIincKt#upAndDown(I)I:0" ["spec.LocalsIincKt#upAndDown(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0") "spec.LocalsIincKt#upAndDown(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIincKt#upAndDown(I)I") (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIincKt#upAndDown(I)I" (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIincKt#upAndDown(I)I" (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIincKt#upAndDown(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIincKt#upAndDown(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIincKt#upAndDown(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0") "spec.LocalsIincKt#upAndDown(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0") (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIincKt#upAndDown(I)I:0") "spec.LocalsIincKt#upAndDown(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIincKt#upAndDown(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#addM128(I)I" _root_.spec.LocalsIincKt.addM128

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#dec1(I)I" _root_.spec.LocalsIincKt.dec1

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#decM128(I)I" _root_.spec.LocalsIincKt.decM128

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#inc1(I)I" _root_.spec.LocalsIincKt.inc1

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#inc127(I)I" _root_.spec.LocalsIincKt.inc127

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#incWithLong(JI)J" _root_.spec.LocalsIincKt.incWithLong

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#onLocal(I)I" _root_.spec.LocalsIincKt.onLocal

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#postPre(I)I" _root_.spec.LocalsIincKt.postPre

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#postThenRead(I)I" _root_.spec.LocalsIincKt.postThenRead

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#postValue(I)I" _root_.spec.LocalsIincKt.postValue

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#preThenRead(I)I" _root_.spec.LocalsIincKt.preThenRead

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#preValue(I)I" _root_.spec.LocalsIincKt.preValue

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#repeated(I)I" _root_.spec.LocalsIincKt.repeated

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#sub127(I)I" _root_.spec.LocalsIincKt.sub127

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#twoCounters(II)I" _root_.spec.LocalsIincKt.twoCounters

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIincKt#upAndDown(I)I" _root_.spec.LocalsIincKt.upAndDown

-- tv-method: "spec.LocalsIincKt#addM128(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.addM128.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#addM128(I)I" _root_.spec.LocalsIincKt.addM128 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#dec1(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.dec1.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#dec1(I)I" _root_.spec.LocalsIincKt.dec1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#decM128(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.decM128.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#decM128(I)I" _root_.spec.LocalsIincKt.decM128 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#inc1(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.inc1.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#inc1(I)I" _root_.spec.LocalsIincKt.inc1 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#inc127(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.inc127.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#inc127(I)I" _root_.spec.LocalsIincKt.inc127 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#incWithLong(JI)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LocalsIincKt.incWithLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#incWithLong(JI)J" _root_.spec.LocalsIincKt.incWithLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#onLocal(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.onLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#onLocal(I)I" _root_.spec.LocalsIincKt.onLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#postPre(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.postPre.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#postPre(I)I" _root_.spec.LocalsIincKt.postPre [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#postThenRead(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.postThenRead.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#postThenRead(I)I" _root_.spec.LocalsIincKt.postThenRead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#postValue(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.postValue.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#postValue(I)I" _root_.spec.LocalsIincKt.postValue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#preThenRead(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.preThenRead.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#preThenRead(I)I" _root_.spec.LocalsIincKt.preThenRead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#preValue(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.preValue.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#preValue(I)I" _root_.spec.LocalsIincKt.preValue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#repeated(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.repeated.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#repeated(I)I" _root_.spec.LocalsIincKt.repeated [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#sub127(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.sub127.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#sub127(I)I" _root_.spec.LocalsIincKt.sub127 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#twoCounters(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.twoCounters.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#twoCounters(II)I" _root_.spec.LocalsIincKt.twoCounters [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIincKt#upAndDown(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIincKt.upAndDown.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIincKt#upAndDown(I)I" _root_.spec.LocalsIincKt.upAndDown [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
