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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallBoolArgKt#callPick(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallBoolArgKt#viaAnd(ZZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallBoolArgKt#viaCall(ZZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallBoolArgKt#viaCompare(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallBoolArgKt#viaConst(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallBoolArgKt#viaFlags([ZIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallBoolArgKt#viaNot(ZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallBoolArgKt#viaParam(ZII)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#callPick(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#viaAnd(ZZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#viaCall(ZZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#viaCompare(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#viaConst(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#viaFlags([ZIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#viaNot(ZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#viaParam(ZII)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_active_leaf "active:spec.CallBoolArgKt#both(ZZ)Z:0" ["spec.CallBoolArgKt#both(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0") "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#both(ZZ)Z") (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0") (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallBoolArgKt#both(ZZ)Z" (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallBoolArgKt#both(ZZ)Z" (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0") "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0") (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#both(ZZ)Z:0") "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I" "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_activation_reach _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I" "spec.CallBoolArgKt#callPick(II)I" "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I" "spec.CallBoolArgKt#callPick(II)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallBoolArgKt#callPick(II)I:0" ["spec.CallBoolArgKt#callPick(II)I", "spec.CallBoolArgKt#isPos(I)Z", "spec.CallBoolArgKt#pick(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") "spec.CallBoolArgKt#callPick(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#isPos(I)Z") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I" (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I" (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_route_record _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") "spec.CallBoolArgKt#callPick(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#callPick(II)I:0") "spec.CallBoolArgKt#callPick(II)I"

achates_tv_words _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_active_leaf "active:spec.CallBoolArgKt#isPos(I)Z:0" ["spec.CallBoolArgKt#isPos(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0") "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#isPos(I)Z") (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0") (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallBoolArgKt#isPos(I)Z" (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallBoolArgKt#isPos(I)Z" (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0") "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0") (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#isPos(I)Z:0") "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_words _root_.Ir.doc "spec.CallBoolArgKt#isPos(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallBoolArgKt#pick(ZII)I:0" ["spec.CallBoolArgKt#pick(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I" (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I" (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#pick(ZII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_words _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallBoolArgKt#viaAnd(ZZII)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallBoolArgKt#viaAnd(ZZII)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallBoolArgKt#viaAnd(ZZII)I" "spec.CallBoolArgKt#viaAnd(ZZII)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0" ["spec.CallBoolArgKt#pick(ZII)I", "spec.CallBoolArgKt#viaAnd(ZZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0") "spec.CallBoolArgKt#viaAnd(ZZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#viaAnd(ZZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallBoolArgKt#viaAnd(ZZII)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallBoolArgKt#viaAnd(ZZII)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallBoolArgKt#viaAnd(ZZII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallBoolArgKt#viaAnd(ZZII)I"

achates_tv_route_record _root_.Ir.doc "spec.CallBoolArgKt#viaAnd(ZZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0") "spec.CallBoolArgKt#viaAnd(ZZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaAnd(ZZII)I:0") "spec.CallBoolArgKt#viaAnd(ZZII)I"

achates_tv_words _root_.Ir.doc "spec.CallBoolArgKt#viaAnd(ZZII)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I" "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_activation_reach _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I" "spec.CallBoolArgKt#viaCall(ZZII)I" "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I" "spec.CallBoolArgKt#viaCall(ZZII)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallBoolArgKt#viaCall(ZZII)I:0" ["spec.CallBoolArgKt#both(ZZ)Z", "spec.CallBoolArgKt#pick(ZII)I", "spec.CallBoolArgKt#viaCall(ZZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") "spec.CallBoolArgKt#viaCall(ZZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#both(ZZ)Z") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I"

achates_tv_route_record _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") "spec.CallBoolArgKt#both(ZZ)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") "spec.CallBoolArgKt#viaCall(ZZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCall(ZZII)I:0") "spec.CallBoolArgKt#viaCall(ZZII)I"

achates_tv_words _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallBoolArgKt#viaCompare(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallBoolArgKt#viaCompare(II)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallBoolArgKt#viaCompare(II)I" "spec.CallBoolArgKt#viaCompare(II)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallBoolArgKt#viaCompare(II)I:0" ["spec.CallBoolArgKt#pick(ZII)I", "spec.CallBoolArgKt#viaCompare(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0") "spec.CallBoolArgKt#viaCompare(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#viaCompare(II)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallBoolArgKt#viaCompare(II)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallBoolArgKt#viaCompare(II)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallBoolArgKt#viaCompare(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallBoolArgKt#viaCompare(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallBoolArgKt#viaCompare(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0") "spec.CallBoolArgKt#viaCompare(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaCompare(II)I:0") "spec.CallBoolArgKt#viaCompare(II)I"

achates_tv_words _root_.Ir.doc "spec.CallBoolArgKt#viaCompare(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallBoolArgKt#viaConst(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallBoolArgKt#viaConst(II)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallBoolArgKt#viaConst(II)I" "spec.CallBoolArgKt#viaConst(II)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallBoolArgKt#viaConst(II)I:0" ["spec.CallBoolArgKt#pick(ZII)I", "spec.CallBoolArgKt#viaConst(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0") "spec.CallBoolArgKt#viaConst(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#viaConst(II)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallBoolArgKt#viaConst(II)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallBoolArgKt#viaConst(II)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallBoolArgKt#viaConst(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallBoolArgKt#viaConst(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallBoolArgKt#viaConst(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0") "spec.CallBoolArgKt#viaConst(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaConst(II)I:0") "spec.CallBoolArgKt#viaConst(II)I"

achates_tv_words _root_.Ir.doc "spec.CallBoolArgKt#viaConst(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallBoolArgKt#viaFlags([ZIII)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallBoolArgKt#viaFlags([ZIII)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallBoolArgKt#viaFlags([ZIII)I" "spec.CallBoolArgKt#viaFlags([ZIII)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0" ["spec.CallBoolArgKt#pick(ZII)I", "spec.CallBoolArgKt#viaFlags([ZIII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0") "spec.CallBoolArgKt#viaFlags([ZIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#viaFlags([ZIII)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallBoolArgKt#viaFlags([ZIII)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallBoolArgKt#viaFlags([ZIII)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallBoolArgKt#viaFlags([ZIII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallBoolArgKt#viaFlags([ZIII)I"

achates_tv_route_record _root_.Ir.doc "spec.CallBoolArgKt#viaFlags([ZIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0") "spec.CallBoolArgKt#viaFlags([ZIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaFlags([ZIII)I:0") "spec.CallBoolArgKt#viaFlags([ZIII)I"

achates_tv_words _root_.Ir.doc "spec.CallBoolArgKt#viaFlags([ZIII)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallBoolArgKt#viaNot(ZII)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallBoolArgKt#viaNot(ZII)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallBoolArgKt#viaNot(ZII)I" "spec.CallBoolArgKt#viaNot(ZII)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallBoolArgKt#viaNot(ZII)I:0" ["spec.CallBoolArgKt#pick(ZII)I", "spec.CallBoolArgKt#viaNot(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0") "spec.CallBoolArgKt#viaNot(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#viaNot(ZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallBoolArgKt#viaNot(ZII)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallBoolArgKt#viaNot(ZII)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallBoolArgKt#viaNot(ZII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallBoolArgKt#viaNot(ZII)I"

achates_tv_route_record _root_.Ir.doc "spec.CallBoolArgKt#viaNot(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0") "spec.CallBoolArgKt#viaNot(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaNot(ZII)I:0") "spec.CallBoolArgKt#viaNot(ZII)I"

achates_tv_words _root_.Ir.doc "spec.CallBoolArgKt#viaNot(ZII)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallBoolArgKt#viaParam(ZII)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallBoolArgKt#viaParam(ZII)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallBoolArgKt#viaParam(ZII)I" "spec.CallBoolArgKt#viaParam(ZII)I" "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallBoolArgKt#viaParam(ZII)I:0" ["spec.CallBoolArgKt#pick(ZII)I", "spec.CallBoolArgKt#viaParam(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0") "spec.CallBoolArgKt#viaParam(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallBoolArgKt#viaParam(ZII)I") (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallBoolArgKt#viaParam(ZII)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallBoolArgKt#viaParam(ZII)I" (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallBoolArgKt#viaParam(ZII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallBoolArgKt#viaParam(ZII)I"

achates_tv_route_record _root_.Ir.doc "spec.CallBoolArgKt#viaParam(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0") "spec.CallBoolArgKt#pick(ZII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0") "spec.CallBoolArgKt#viaParam(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0") (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallBoolArgKt#viaParam(ZII)I:0") "spec.CallBoolArgKt#viaParam(ZII)I"

achates_tv_words _root_.Ir.doc "spec.CallBoolArgKt#viaParam(ZII)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallBoolArgKt#both(ZZ)Z" _root_.spec.CallBoolArgKt.both

achates_tv_scalar_entry _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I" _root_.spec.CallBoolArgKt.callPick

achates_tv_scalar_entry _root_.Ir.doc "spec.CallBoolArgKt#isPos(I)Z" _root_.spec.CallBoolArgKt.isPos

achates_tv_scalar_entry _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I" _root_.spec.CallBoolArgKt.pick

achates_tv_scalar_entry _root_.Ir.doc "spec.CallBoolArgKt#viaAnd(ZZII)I" _root_.spec.CallBoolArgKt.viaAnd

achates_tv_scalar_entry _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I" _root_.spec.CallBoolArgKt.viaCall

achates_tv_scalar_entry _root_.Ir.doc "spec.CallBoolArgKt#viaCompare(II)I" _root_.spec.CallBoolArgKt.viaCompare

achates_tv_scalar_entry _root_.Ir.doc "spec.CallBoolArgKt#viaConst(II)I" _root_.spec.CallBoolArgKt.viaConst

achates_tv_scalar_entry _root_.Ir.doc "spec.CallBoolArgKt#viaFlags([ZIII)I" _root_.spec.CallBoolArgKt.viaFlags

achates_tv_scalar_entry _root_.Ir.doc "spec.CallBoolArgKt#viaNot(ZII)I" _root_.spec.CallBoolArgKt.viaNot

achates_tv_scalar_entry _root_.Ir.doc "spec.CallBoolArgKt#viaParam(ZII)I" _root_.spec.CallBoolArgKt.viaParam

-- tv-method: "spec.CallBoolArgKt#both(ZZ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofBool,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallBoolArgKt.both.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallBoolArgKt#both(ZZ)Z" _root_.spec.CallBoolArgKt.both [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallBoolArgKt#pick(ZII)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallBoolArgKt.pick.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallBoolArgKt#pick(ZII)I" _root_.spec.CallBoolArgKt.pick [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallBoolArgKt#isPos(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallBoolArgKt.isPos.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallBoolArgKt#isPos(I)Z" _root_.spec.CallBoolArgKt.isPos [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallBoolArgKt#callPick(II)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallBoolArgKt.callPick.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallBoolArgKt#callPick(II)I" _root_.spec.CallBoolArgKt.callPick [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallBoolArgKt#viaAnd(ZZII)I"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.iand,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallBoolArgKt.viaAnd.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallBoolArgKt#viaAnd(ZZII)I" _root_.spec.CallBoolArgKt.viaAnd [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallBoolArgKt#viaCall(ZZII)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallBoolArgKt.viaCall.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallBoolArgKt#viaCall(ZZII)I" _root_.spec.CallBoolArgKt.viaCall [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallBoolArgKt#viaCompare(II)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallBoolArgKt.viaCompare.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallBoolArgKt#viaCompare(II)I" _root_.spec.CallBoolArgKt.viaCompare [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallBoolArgKt#viaConst(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallBoolArgKt.viaConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallBoolArgKt#viaConst(II)I" _root_.spec.CallBoolArgKt.viaConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#viaFlags([ZIII)I" _root_.spec.CallBoolArgKt.viaFlags _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallBoolArgKt#viaFlags([ZIII)I" _root_.spec.CallBoolArgKt.viaFlags _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.CallBoolArgKt#viaFlags([ZIII)I"
-- tv-kinds: call.static,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem spec.CallBoolArgKt.viaFlags.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallBoolArgKt#viaFlags([ZIII)I" _root_.spec.CallBoolArgKt.viaFlags [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallBoolArgKt#viaNot(ZII)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallBoolArgKt.viaNot.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallBoolArgKt#viaNot(ZII)I" _root_.spec.CallBoolArgKt.viaNot [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallBoolArgKt#viaParam(ZII)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallBoolArgKt.viaParam.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallBoolArgKt#viaParam(ZII)I" _root_.spec.CallBoolArgKt.viaParam [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
