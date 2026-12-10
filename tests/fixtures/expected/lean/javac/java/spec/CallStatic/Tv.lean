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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#addInts(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#callBool(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#callInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#callLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#callMix(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#callMixConst(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#callNarrow(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#callNested(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#callPick(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#cube(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#isPos(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#mix(IJI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#narrow(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#pick(ZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallStatic#twice(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#addInts(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#callBool(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#callInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#callLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#callMix(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#callMixConst(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#callNarrow(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#callNested(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#callPick(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#cube(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#isPos(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#mix(IJI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#narrow(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#pick(ZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallStatic#twice(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#addInts(II)I"

achates_tv_active_leaf "active:spec.CallStatic#addInts(II)I:0" ["spec.CallStatic#addInts(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0") "spec.CallStatic#addInts(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#addInts(II)I") (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0") (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#addInts(II)I" (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#addInts(II)I" (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#addInts(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#addInts(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#addInts(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0") "spec.CallStatic#addInts(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0") (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#addInts(II)I:0") "spec.CallStatic#addInts(II)I"

achates_tv_words _root_.Ir.doc "spec.CallStatic#addInts(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#callBool(II)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStatic#callBool(II)Z" "spec.CallStatic#isPos(I)Z"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStatic#callBool(II)Z" "spec.CallStatic#callBool(II)Z" "spec.CallStatic#isPos(I)Z"

achates_tv_active_leaf "active:spec.CallStatic#callBool(II)Z:0" ["spec.CallStatic#callBool(II)Z", "spec.CallStatic#isPos(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0") "spec.CallStatic#callBool(II)Z"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0") "spec.CallStatic#isPos(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#callBool(II)Z") (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#isPos(I)Z") (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0") (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#callBool(II)Z" (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#callBool(II)Z" (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#callBool(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#callBool(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#callBool(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#isPos(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0") "spec.CallStatic#callBool(II)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0") "spec.CallStatic#isPos(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0") (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callBool(II)Z:0") "spec.CallStatic#callBool(II)Z"

achates_tv_words _root_.Ir.doc "spec.CallStatic#callBool(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#callInt(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStatic#callInt(I)I" "spec.CallStatic#twice(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStatic#callInt(I)I" "spec.CallStatic#callInt(I)I" "spec.CallStatic#twice(I)I"

achates_tv_active_leaf "active:spec.CallStatic#callInt(I)I:0" ["spec.CallStatic#callInt(I)I", "spec.CallStatic#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0") "spec.CallStatic#callInt(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0") "spec.CallStatic#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#callInt(I)I") (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#twice(I)I") (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0") (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#callInt(I)I" (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#callInt(I)I" (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#callInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#callInt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#callInt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#twice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0") "spec.CallStatic#callInt(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0") "spec.CallStatic#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0") (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callInt(I)I:0") "spec.CallStatic#callInt(I)I"

achates_tv_words _root_.Ir.doc "spec.CallStatic#callInt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#callLong(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStatic#callLong(J)J" "spec.CallStatic#cube(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStatic#callLong(J)J" "spec.CallStatic#callLong(J)J" "spec.CallStatic#cube(J)J"

achates_tv_active_leaf "active:spec.CallStatic#callLong(J)J:0" ["spec.CallStatic#callLong(J)J", "spec.CallStatic#cube(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0") "spec.CallStatic#callLong(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0") "spec.CallStatic#cube(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#callLong(J)J") (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#cube(J)J") (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0") (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#callLong(J)J" (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#callLong(J)J" (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#callLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#callLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#callLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#cube(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0") "spec.CallStatic#callLong(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0") "spec.CallStatic#cube(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0") (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callLong(J)J:0") "spec.CallStatic#callLong(J)J"

achates_tv_words _root_.Ir.doc "spec.CallStatic#callLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#callMix(IJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStatic#callMix(IJ)J" "spec.CallStatic#mix(IJI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStatic#callMix(IJ)J" "spec.CallStatic#callMix(IJ)J" "spec.CallStatic#mix(IJI)J"

achates_tv_active_leaf "active:spec.CallStatic#callMix(IJ)J:0" ["spec.CallStatic#callMix(IJ)J", "spec.CallStatic#mix(IJI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0") "spec.CallStatic#callMix(IJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0") "spec.CallStatic#mix(IJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#callMix(IJ)J") (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#mix(IJI)J") (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0") (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#callMix(IJ)J" (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#callMix(IJ)J" (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#callMix(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#callMix(IJ)J"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#callMix(IJ)J"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#mix(IJI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0") "spec.CallStatic#callMix(IJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0") "spec.CallStatic#mix(IJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0") (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMix(IJ)J:0") "spec.CallStatic#callMix(IJ)J"

achates_tv_words _root_.Ir.doc "spec.CallStatic#callMix(IJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#callMixConst(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStatic#callMixConst(J)J" "spec.CallStatic#mix(IJI)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStatic#callMixConst(J)J" "spec.CallStatic#callMixConst(J)J" "spec.CallStatic#mix(IJI)J"

achates_tv_active_leaf "active:spec.CallStatic#callMixConst(J)J:0" ["spec.CallStatic#callMixConst(J)J", "spec.CallStatic#mix(IJI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0") "spec.CallStatic#callMixConst(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0") "spec.CallStatic#mix(IJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#callMixConst(J)J") (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#mix(IJI)J") (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0") (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#callMixConst(J)J" (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#callMixConst(J)J" (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#callMixConst(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#callMixConst(J)J"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#callMixConst(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0") "spec.CallStatic#callMixConst(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0") "spec.CallStatic#mix(IJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0") (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callMixConst(J)J:0") "spec.CallStatic#callMixConst(J)J"

achates_tv_words _root_.Ir.doc "spec.CallStatic#callMixConst(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#callNarrow(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStatic#callNarrow(II)I" "spec.CallStatic#narrow(J)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStatic#callNarrow(II)I" "spec.CallStatic#callNarrow(II)I" "spec.CallStatic#narrow(J)I"

achates_tv_active_leaf "active:spec.CallStatic#callNarrow(II)I:0" ["spec.CallStatic#callNarrow(II)I", "spec.CallStatic#narrow(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0") "spec.CallStatic#callNarrow(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0") "spec.CallStatic#narrow(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#callNarrow(II)I") (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#narrow(J)I") (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0") (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#callNarrow(II)I" (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#callNarrow(II)I" (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#callNarrow(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#callNarrow(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#callNarrow(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#narrow(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0") "spec.CallStatic#callNarrow(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0") "spec.CallStatic#narrow(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0") (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNarrow(II)I:0") "spec.CallStatic#callNarrow(II)I"

achates_tv_words _root_.Ir.doc "spec.CallStatic#callNarrow(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#callNested(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStatic#callNested(II)I" "spec.CallStatic#addInts(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStatic#callNested(II)I" "spec.CallStatic#callNested(II)I" "spec.CallStatic#addInts(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStatic#callNested(II)I" "spec.CallStatic#twice(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStatic#callNested(II)I" "spec.CallStatic#callNested(II)I" "spec.CallStatic#twice(I)I"

achates_tv_active_leaf "active:spec.CallStatic#callNested(II)I:0" ["spec.CallStatic#addInts(II)I", "spec.CallStatic#callNested(II)I", "spec.CallStatic#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") "spec.CallStatic#addInts(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") "spec.CallStatic#callNested(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") "spec.CallStatic#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#addInts(II)I") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#callNested(II)I") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#twice(I)I") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#callNested(II)I" (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#callNested(II)I" (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#callNested(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#callNested(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#callNested(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") "spec.CallStatic#addInts(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") "spec.CallStatic#callNested(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") "spec.CallStatic#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callNested(II)I:0") "spec.CallStatic#callNested(II)I"

achates_tv_words _root_.Ir.doc "spec.CallStatic#callNested(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#callPick(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStatic#callPick(II)I" "spec.CallStatic#isPos(I)Z"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStatic#callPick(II)I" "spec.CallStatic#callPick(II)I" "spec.CallStatic#isPos(I)Z"

achates_tv_activation_edge _root_.Ir.doc "spec.CallStatic#callPick(II)I" "spec.CallStatic#pick(ZII)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallStatic#callPick(II)I" "spec.CallStatic#callPick(II)I" "spec.CallStatic#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallStatic#callPick(II)I:0" ["spec.CallStatic#callPick(II)I", "spec.CallStatic#isPos(I)Z", "spec.CallStatic#pick(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") "spec.CallStatic#callPick(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") "spec.CallStatic#isPos(I)Z"

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") "spec.CallStatic#pick(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#callPick(II)I") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#isPos(I)Z") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#pick(ZII)I") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#callPick(II)I" (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#callPick(II)I" (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#callPick(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#callPick(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#callPick(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallStatic#pick(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") "spec.CallStatic#callPick(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") "spec.CallStatic#isPos(I)Z"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") "spec.CallStatic#pick(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#callPick(II)I:0") "spec.CallStatic#callPick(II)I"

achates_tv_words _root_.Ir.doc "spec.CallStatic#callPick(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#cube(J)J"

achates_tv_active_leaf "active:spec.CallStatic#cube(J)J:0" ["spec.CallStatic#cube(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#cube(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStatic#cube(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#cube(J)J:0") "spec.CallStatic#cube(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#cube(J)J") (achates_tv_active% "active:spec.CallStatic#cube(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#cube(J)J:0") (achates_tv_active% "active:spec.CallStatic#cube(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#cube(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#cube(J)J" (achates_tv_active% "active:spec.CallStatic#cube(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#cube(J)J" (achates_tv_active% "active:spec.CallStatic#cube(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#cube(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#cube(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#cube(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#cube(J)J:0") "spec.CallStatic#cube(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#cube(J)J:0") (achates_tv_active% "active:spec.CallStatic#cube(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#cube(J)J:0") "spec.CallStatic#cube(J)J"

achates_tv_words _root_.Ir.doc "spec.CallStatic#cube(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#isPos(I)Z"

achates_tv_active_leaf "active:spec.CallStatic#isPos(I)Z:0" ["spec.CallStatic#isPos(I)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0") "spec.CallStatic#isPos(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#isPos(I)Z") (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0") (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#isPos(I)Z" (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#isPos(I)Z" (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#isPos(I)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#isPos(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0") "spec.CallStatic#isPos(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0") (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#isPos(I)Z:0") "spec.CallStatic#isPos(I)Z"

achates_tv_words _root_.Ir.doc "spec.CallStatic#isPos(I)Z"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#mix(IJI)J"

achates_tv_active_leaf "active:spec.CallStatic#mix(IJI)J:0" ["spec.CallStatic#mix(IJI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0") "spec.CallStatic#mix(IJI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#mix(IJI)J") (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0") (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#mix(IJI)J" (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#mix(IJI)J" (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#mix(IJI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#mix(IJI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0") "spec.CallStatic#mix(IJI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0") (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#mix(IJI)J:0") "spec.CallStatic#mix(IJI)J"

achates_tv_words _root_.Ir.doc "spec.CallStatic#mix(IJI)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#narrow(J)I"

achates_tv_active_leaf "active:spec.CallStatic#narrow(J)I:0" ["spec.CallStatic#narrow(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0") "spec.CallStatic#narrow(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#narrow(J)I") (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0") (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#narrow(J)I" (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#narrow(J)I" (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#narrow(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#narrow(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0") "spec.CallStatic#narrow(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0") (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#narrow(J)I:0") "spec.CallStatic#narrow(J)I"

achates_tv_words _root_.Ir.doc "spec.CallStatic#narrow(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#pick(ZII)I"

achates_tv_active_leaf "active:spec.CallStatic#pick(ZII)I:0" ["spec.CallStatic#pick(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0") "spec.CallStatic#pick(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#pick(ZII)I") (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0") (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#pick(ZII)I" (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#pick(ZII)I" (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#pick(ZII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#pick(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0") "spec.CallStatic#pick(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0") (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#pick(ZII)I:0") "spec.CallStatic#pick(ZII)I"

achates_tv_words _root_.Ir.doc "spec.CallStatic#pick(ZII)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallStatic#twice(I)I"

achates_tv_active_leaf "active:spec.CallStatic#twice(I)I:0" ["spec.CallStatic#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallStatic#twice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallStatic#twice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallStatic#twice(I)I:0") "spec.CallStatic#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallStatic#twice(I)I") (achates_tv_active% "active:spec.CallStatic#twice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#twice(I)I:0") (achates_tv_active% "active:spec.CallStatic#twice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#twice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallStatic#twice(I)I" (achates_tv_active% "active:spec.CallStatic#twice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallStatic#twice(I)I" (achates_tv_active% "active:spec.CallStatic#twice(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallStatic#twice(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallStatic#twice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#twice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#twice(I)I:0") "spec.CallStatic#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#twice(I)I:0") (achates_tv_active% "active:spec.CallStatic#twice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallStatic#twice(I)I:0") "spec.CallStatic#twice(I)I"

achates_tv_words _root_.Ir.doc "spec.CallStatic#twice(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#addInts(II)I" _root_.spec.CallStatic.addInts

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#callBool(II)Z" _root_.spec.CallStatic.callBool

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#callInt(I)I" _root_.spec.CallStatic.callInt

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#callLong(J)J" _root_.spec.CallStatic.callLong

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#callMix(IJ)J" _root_.spec.CallStatic.callMix

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#callMixConst(J)J" _root_.spec.CallStatic.callMixConst

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#callNarrow(II)I" _root_.spec.CallStatic.callNarrow

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#callNested(II)I" _root_.spec.CallStatic.callNested

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#callPick(II)I" _root_.spec.CallStatic.callPick

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#cube(J)J" _root_.spec.CallStatic.cube

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#isPos(I)Z" _root_.spec.CallStatic.isPos

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#mix(IJI)J" _root_.spec.CallStatic.mix

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#narrow(J)I" _root_.spec.CallStatic.narrow

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#pick(ZII)I" _root_.spec.CallStatic.pick

achates_tv_scalar_entry _root_.Ir.doc "spec.CallStatic#twice(I)I" _root_.spec.CallStatic.twice

-- tv-method: "spec.CallStatic#addInts(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallStatic.addInts.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#addInts(II)I" _root_.spec.CallStatic.addInts [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#isPos(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmple,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallStatic.isPos.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#isPos(I)Z" _root_.spec.CallStatic.isPos [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#callBool(II)Z"
-- tv-kinds: call.static,expr.binop,expr.conv,expr.load,op.isub,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallStatic.callBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#callBool(II)Z" _root_.spec.CallStatic.callBool [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#twice(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallStatic.twice.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#twice(I)I" _root_.spec.CallStatic.twice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#callInt(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallStatic.callInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#callInt(I)I" _root_.spec.CallStatic.callInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#cube(J)J"
-- tv-kinds: expr.binop,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.CallStatic.cube.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#cube(J)J" _root_.spec.CallStatic.cube [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#callLong(J)J"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.CallStatic.callLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#callLong(J)J" _root_.spec.CallStatic.callLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#mix(IJI)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ladd,op.lmul,op.lsub,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallStatic.mix.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#mix(IJI)J" _root_.spec.CallStatic.mix [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#callMix(IJ)J"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallStatic.callMix.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#callMix(IJ)J" _root_.spec.CallStatic.callMix [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#callMixConst(J)J"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallStatic.callMixConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#callMixConst(J)J" _root_.spec.CallStatic.callMixConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#narrow(J)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.lshr,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallStatic.narrow.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#narrow(J)I" _root_.spec.CallStatic.narrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#callNarrow(II)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ladd,op.lshl,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallStatic.callNarrow.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#callNarrow(II)I" _root_.spec.CallStatic.callNarrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#callNested(II)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallStatic.callNested.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#callNested(II)I" _root_.spec.CallStatic.callNested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#pick(ZII)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.CallStatic.pick.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#pick(ZII)I" _root_.spec.CallStatic.pick [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallStatic#callPick(II)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallStatic.callPick.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallStatic#callPick(II)I" _root_.spec.CallStatic.callPick [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
