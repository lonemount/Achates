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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#addInts(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#callBool(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#callInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#callLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#callMix(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#callMixConst(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#callNarrow(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#callNested(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#callPick(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#cube(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#isPos(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#mix(IJI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#narrow(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#pick(ZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStaticKt#twice(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#addInts(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#callBool(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#callInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#callLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#callMix(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#callMixConst(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#callNarrow(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#callNested(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#callPick(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#cube(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#isPos(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#mix(IJI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#narrow(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#pick(ZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStaticKt#twice(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#addInts(II)I"

achates_tv_active_leaf "active:spec.CallStaticKt#addInts(II)I:0" ["spec.CallStaticKt#addInts(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0") "spec.CallStaticKt#addInts(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#addInts(II)I") (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0") (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#addInts(II)I" (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#addInts(II)I" (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#addInts(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#addInts(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#addInts(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0") "spec.CallStaticKt#addInts(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0") (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#addInts(II)I:0") "spec.CallStaticKt#addInts(II)I"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#addInts(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#callBool(II)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStaticKt#callBool(II)Z" "spec.CallStaticKt#isPos(I)Z"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStaticKt#callBool(II)Z" "spec.CallStaticKt#callBool(II)Z" "spec.CallStaticKt#isPos(I)Z"

achates_tv_active_leaf "active:spec.CallStaticKt#callBool(II)Z:0" ["spec.CallStaticKt#callBool(II)Z", "spec.CallStaticKt#isPos(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0") "spec.CallStaticKt#callBool(II)Z"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0") "spec.CallStaticKt#isPos(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#callBool(II)Z") (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#isPos(I)Z") (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0") (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#callBool(II)Z" (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#callBool(II)Z" (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#callBool(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#callBool(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#callBool(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#isPos(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0") "spec.CallStaticKt#callBool(II)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0") "spec.CallStaticKt#isPos(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0") (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callBool(II)Z:0") "spec.CallStaticKt#callBool(II)Z"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#callBool(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#callInt(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStaticKt#callInt(I)I" "spec.CallStaticKt#twice(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStaticKt#callInt(I)I" "spec.CallStaticKt#callInt(I)I" "spec.CallStaticKt#twice(I)I"

achates_tv_active_leaf "active:spec.CallStaticKt#callInt(I)I:0" ["spec.CallStaticKt#callInt(I)I", "spec.CallStaticKt#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0") "spec.CallStaticKt#callInt(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0") "spec.CallStaticKt#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#callInt(I)I") (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#twice(I)I") (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0") (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#callInt(I)I" (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#callInt(I)I" (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#callInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#callInt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#callInt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#twice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0") "spec.CallStaticKt#callInt(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0") "spec.CallStaticKt#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0") (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callInt(I)I:0") "spec.CallStaticKt#callInt(I)I"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#callInt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#callLong(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStaticKt#callLong(J)J" "spec.CallStaticKt#cube(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStaticKt#callLong(J)J" "spec.CallStaticKt#callLong(J)J" "spec.CallStaticKt#cube(J)J"

achates_tv_active_leaf "active:spec.CallStaticKt#callLong(J)J:0" ["spec.CallStaticKt#callLong(J)J", "spec.CallStaticKt#cube(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0") "spec.CallStaticKt#callLong(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0") "spec.CallStaticKt#cube(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#callLong(J)J") (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#cube(J)J") (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0") (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#callLong(J)J" (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#callLong(J)J" (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#callLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#callLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#callLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#cube(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0") "spec.CallStaticKt#callLong(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0") "spec.CallStaticKt#cube(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0") (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callLong(J)J:0") "spec.CallStaticKt#callLong(J)J"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#callLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#callMix(IJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStaticKt#callMix(IJ)J" "spec.CallStaticKt#mix(IJI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStaticKt#callMix(IJ)J" "spec.CallStaticKt#callMix(IJ)J" "spec.CallStaticKt#mix(IJI)J"

achates_tv_active_leaf "active:spec.CallStaticKt#callMix(IJ)J:0" ["spec.CallStaticKt#callMix(IJ)J", "spec.CallStaticKt#mix(IJI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0") "spec.CallStaticKt#callMix(IJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0") "spec.CallStaticKt#mix(IJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#callMix(IJ)J") (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#mix(IJI)J") (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0") (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#callMix(IJ)J" (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#callMix(IJ)J" (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#callMix(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#callMix(IJ)J"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#callMix(IJ)J"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#mix(IJI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0") "spec.CallStaticKt#callMix(IJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0") "spec.CallStaticKt#mix(IJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0") (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMix(IJ)J:0") "spec.CallStaticKt#callMix(IJ)J"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#callMix(IJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#callMixConst(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStaticKt#callMixConst(J)J" "spec.CallStaticKt#mix(IJI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStaticKt#callMixConst(J)J" "spec.CallStaticKt#callMixConst(J)J" "spec.CallStaticKt#mix(IJI)J"

achates_tv_active_leaf "active:spec.CallStaticKt#callMixConst(J)J:0" ["spec.CallStaticKt#callMixConst(J)J", "spec.CallStaticKt#mix(IJI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0") "spec.CallStaticKt#callMixConst(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0") "spec.CallStaticKt#mix(IJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#callMixConst(J)J") (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#mix(IJI)J") (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0") (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#callMixConst(J)J" (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#callMixConst(J)J" (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#callMixConst(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#callMixConst(J)J"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#callMixConst(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0") "spec.CallStaticKt#callMixConst(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0") "spec.CallStaticKt#mix(IJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0") (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callMixConst(J)J:0") "spec.CallStaticKt#callMixConst(J)J"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#callMixConst(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#callNarrow(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStaticKt#callNarrow(II)I" "spec.CallStaticKt#narrow(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStaticKt#callNarrow(II)I" "spec.CallStaticKt#callNarrow(II)I" "spec.CallStaticKt#narrow(J)I"

achates_tv_active_leaf "active:spec.CallStaticKt#callNarrow(II)I:0" ["spec.CallStaticKt#callNarrow(II)I", "spec.CallStaticKt#narrow(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0") "spec.CallStaticKt#callNarrow(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0") "spec.CallStaticKt#narrow(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#callNarrow(II)I") (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#narrow(J)I") (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0") (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#callNarrow(II)I" (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#callNarrow(II)I" (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#callNarrow(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#callNarrow(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#callNarrow(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#narrow(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0") "spec.CallStaticKt#callNarrow(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0") "spec.CallStaticKt#narrow(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0") (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNarrow(II)I:0") "spec.CallStaticKt#callNarrow(II)I"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#callNarrow(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#callNested(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStaticKt#callNested(II)I" "spec.CallStaticKt#addInts(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStaticKt#callNested(II)I" "spec.CallStaticKt#callNested(II)I" "spec.CallStaticKt#addInts(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStaticKt#callNested(II)I" "spec.CallStaticKt#twice(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStaticKt#callNested(II)I" "spec.CallStaticKt#callNested(II)I" "spec.CallStaticKt#twice(I)I"

achates_tv_active_leaf "active:spec.CallStaticKt#callNested(II)I:0" ["spec.CallStaticKt#addInts(II)I", "spec.CallStaticKt#callNested(II)I", "spec.CallStaticKt#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") "spec.CallStaticKt#addInts(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") "spec.CallStaticKt#callNested(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") "spec.CallStaticKt#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#addInts(II)I") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#callNested(II)I") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#twice(I)I") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#callNested(II)I" (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#callNested(II)I" (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#callNested(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#callNested(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#callNested(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") "spec.CallStaticKt#addInts(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") "spec.CallStaticKt#callNested(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") "spec.CallStaticKt#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callNested(II)I:0") "spec.CallStaticKt#callNested(II)I"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#callNested(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#callPick(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStaticKt#callPick(II)I" "spec.CallStaticKt#isPos(I)Z"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStaticKt#callPick(II)I" "spec.CallStaticKt#callPick(II)I" "spec.CallStaticKt#isPos(I)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStaticKt#callPick(II)I" "spec.CallStaticKt#pick(ZII)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStaticKt#callPick(II)I" "spec.CallStaticKt#callPick(II)I" "spec.CallStaticKt#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallStaticKt#callPick(II)I:0" ["spec.CallStaticKt#callPick(II)I", "spec.CallStaticKt#isPos(I)Z", "spec.CallStaticKt#pick(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") "spec.CallStaticKt#callPick(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") "spec.CallStaticKt#isPos(I)Z"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") "spec.CallStaticKt#pick(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#callPick(II)I") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#isPos(I)Z") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#pick(ZII)I") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#callPick(II)I" (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#callPick(II)I" (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#callPick(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#callPick(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#callPick(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStaticKt#pick(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") "spec.CallStaticKt#callPick(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") "spec.CallStaticKt#isPos(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") "spec.CallStaticKt#pick(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#callPick(II)I:0") "spec.CallStaticKt#callPick(II)I"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#callPick(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#cube(J)J"

achates_tv_active_leaf "active:spec.CallStaticKt#cube(J)J:0" ["spec.CallStaticKt#cube(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0") "spec.CallStaticKt#cube(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#cube(J)J") (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0") (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#cube(J)J" (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#cube(J)J" (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#cube(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#cube(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0") "spec.CallStaticKt#cube(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0") (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#cube(J)J:0") "spec.CallStaticKt#cube(J)J"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#cube(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#isPos(I)Z"

achates_tv_active_leaf "active:spec.CallStaticKt#isPos(I)Z:0" ["spec.CallStaticKt#isPos(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0") "spec.CallStaticKt#isPos(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#isPos(I)Z") (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0") (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#isPos(I)Z" (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#isPos(I)Z" (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#isPos(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#isPos(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0") "spec.CallStaticKt#isPos(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0") (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#isPos(I)Z:0") "spec.CallStaticKt#isPos(I)Z"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#isPos(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#mix(IJI)J"

achates_tv_active_leaf "active:spec.CallStaticKt#mix(IJI)J:0" ["spec.CallStaticKt#mix(IJI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0") "spec.CallStaticKt#mix(IJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#mix(IJI)J") (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0") (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#mix(IJI)J" (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#mix(IJI)J" (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#mix(IJI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#mix(IJI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0") "spec.CallStaticKt#mix(IJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0") (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#mix(IJI)J:0") "spec.CallStaticKt#mix(IJI)J"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#mix(IJI)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#narrow(J)I"

achates_tv_active_leaf "active:spec.CallStaticKt#narrow(J)I:0" ["spec.CallStaticKt#narrow(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0") "spec.CallStaticKt#narrow(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#narrow(J)I") (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0") (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#narrow(J)I" (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#narrow(J)I" (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#narrow(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#narrow(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0") "spec.CallStaticKt#narrow(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0") (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#narrow(J)I:0") "spec.CallStaticKt#narrow(J)I"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#narrow(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallStaticKt#pick(ZII)I:0" ["spec.CallStaticKt#pick(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0") "spec.CallStaticKt#pick(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#pick(ZII)I") (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0") (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#pick(ZII)I" (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#pick(ZII)I" (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#pick(ZII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#pick(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0") "spec.CallStaticKt#pick(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0") (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#pick(ZII)I:0") "spec.CallStaticKt#pick(ZII)I"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#pick(ZII)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStaticKt#twice(I)I"

achates_tv_active_leaf "active:spec.CallStaticKt#twice(I)I:0" ["spec.CallStaticKt#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0") "spec.CallStaticKt#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStaticKt#twice(I)I") (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0") (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStaticKt#twice(I)I" (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStaticKt#twice(I)I" (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStaticKt#twice(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStaticKt#twice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0") "spec.CallStaticKt#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0") (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStaticKt#twice(I)I:0") "spec.CallStaticKt#twice(I)I"

achates_tv_words _root_.Ir.doc "spec.CallStaticKt#twice(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#addInts(II)I" _root_.spec.CallStaticKt.addInts

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#callBool(II)Z" _root_.spec.CallStaticKt.callBool

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#callInt(I)I" _root_.spec.CallStaticKt.callInt

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#callLong(J)J" _root_.spec.CallStaticKt.callLong

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#callMix(IJ)J" _root_.spec.CallStaticKt.callMix

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#callMixConst(J)J" _root_.spec.CallStaticKt.callMixConst

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#callNarrow(II)I" _root_.spec.CallStaticKt.callNarrow

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#callNested(II)I" _root_.spec.CallStaticKt.callNested

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#callPick(II)I" _root_.spec.CallStaticKt.callPick

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#cube(J)J" _root_.spec.CallStaticKt.cube

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#isPos(I)Z" _root_.spec.CallStaticKt.isPos

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#mix(IJI)J" _root_.spec.CallStaticKt.mix

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#narrow(J)I" _root_.spec.CallStaticKt.narrow

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#pick(ZII)I" _root_.spec.CallStaticKt.pick

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStaticKt#twice(I)I" _root_.spec.CallStaticKt.twice

-- tv-method: "spec.CallStaticKt#addInts(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallStaticKt.addInts.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#addInts(II)I" _root_.spec.CallStaticKt.addInts [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#isPos(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallStaticKt.isPos.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#isPos(I)Z" _root_.spec.CallStaticKt.isPos [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#callBool(II)Z"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.isub,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallStaticKt.callBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#callBool(II)Z" _root_.spec.CallStaticKt.callBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#twice(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallStaticKt.twice.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#twice(I)I" _root_.spec.CallStaticKt.twice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#callInt(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallStaticKt.callInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#callInt(I)I" _root_.spec.CallStaticKt.callInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#cube(J)J"
-- tv-kinds: expr.binop,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.CallStaticKt.cube.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#cube(J)J" _root_.spec.CallStaticKt.cube [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#callLong(J)J"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.CallStaticKt.callLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#callLong(J)J" _root_.spec.CallStaticKt.callLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#mix(IJI)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ladd,op.lmul,op.lsub,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallStaticKt.mix.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#mix(IJI)J" _root_.spec.CallStaticKt.mix [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#callMix(IJ)J"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallStaticKt.callMix.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#callMix(IJ)J" _root_.spec.CallStaticKt.callMix [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#callMixConst(J)J"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallStaticKt.callMixConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#callMixConst(J)J" _root_.spec.CallStaticKt.callMixConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#narrow(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallStaticKt.narrow.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#narrow(J)I" _root_.spec.CallStaticKt.narrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#callNarrow(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ladd,op.lshl,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallStaticKt.callNarrow.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#callNarrow(II)I" _root_.spec.CallStaticKt.callNarrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#callNested(II)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallStaticKt.callNested.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#callNested(II)I" _root_.spec.CallStaticKt.callNested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#pick(ZII)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallStaticKt.pick.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#pick(ZII)I" _root_.spec.CallStaticKt.pick [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStaticKt#callPick(II)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallStaticKt.callPick.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStaticKt#callPick(II)I" _root_.spec.CallStaticKt.callPick [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
