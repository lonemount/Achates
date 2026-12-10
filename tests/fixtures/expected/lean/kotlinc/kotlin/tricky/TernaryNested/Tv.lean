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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNestedKt#armsNested(ZZIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNestedKt#bucket(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNestedKt#clampRange(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNestedKt#fourWay(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNestedKt#median3(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNestedKt#sign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNestedKt#signLong(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNestedKt#armsNested(ZZIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNestedKt#bucket(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNestedKt#clampRange(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNestedKt#fourWay(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNestedKt#median3(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNestedKt#sign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNestedKt#signLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNestedKt#armsNested(ZZIII)I"

achates_tv_active_leaf "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0" ["tricky.TernaryNestedKt#armsNested(ZZIII)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0") "tricky.TernaryNestedKt#armsNested(ZZIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNestedKt#armsNested(ZZIII)I") (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0") (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNestedKt#armsNested(ZZIII)I" (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNestedKt#armsNested(ZZIII)I" (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNestedKt#armsNested(ZZIII)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNestedKt#armsNested(ZZIII)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNestedKt#armsNested(ZZIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0") "tricky.TernaryNestedKt#armsNested(ZZIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0") (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#armsNested(ZZIII)I:0") "tricky.TernaryNestedKt#armsNested(ZZIII)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryNestedKt#armsNested(ZZIII)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNestedKt#bucket(I)I"

achates_tv_active_leaf "active:tricky.TernaryNestedKt#bucket(I)I:0" ["tricky.TernaryNestedKt#bucket(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0") "tricky.TernaryNestedKt#bucket(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNestedKt#bucket(I)I") (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0") (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNestedKt#bucket(I)I" (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNestedKt#bucket(I)I" (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNestedKt#bucket(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNestedKt#bucket(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNestedKt#bucket(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0") "tricky.TernaryNestedKt#bucket(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0") (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#bucket(I)I:0") "tricky.TernaryNestedKt#bucket(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryNestedKt#bucket(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNestedKt#clampRange(III)I"

achates_tv_active_leaf "active:tricky.TernaryNestedKt#clampRange(III)I:0" ["tricky.TernaryNestedKt#clampRange(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0") "tricky.TernaryNestedKt#clampRange(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNestedKt#clampRange(III)I") (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0") (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNestedKt#clampRange(III)I" (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNestedKt#clampRange(III)I" (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNestedKt#clampRange(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNestedKt#clampRange(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNestedKt#clampRange(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0") "tricky.TernaryNestedKt#clampRange(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0") (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#clampRange(III)I:0") "tricky.TernaryNestedKt#clampRange(III)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryNestedKt#clampRange(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNestedKt#fourWay(II)I"

achates_tv_active_leaf "active:tricky.TernaryNestedKt#fourWay(II)I:0" ["tricky.TernaryNestedKt#fourWay(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0") "tricky.TernaryNestedKt#fourWay(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNestedKt#fourWay(II)I") (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0") (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNestedKt#fourWay(II)I" (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNestedKt#fourWay(II)I" (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNestedKt#fourWay(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNestedKt#fourWay(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNestedKt#fourWay(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0") "tricky.TernaryNestedKt#fourWay(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0") (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#fourWay(II)I:0") "tricky.TernaryNestedKt#fourWay(II)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryNestedKt#fourWay(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNestedKt#median3(III)I"

achates_tv_active_leaf "active:tricky.TernaryNestedKt#median3(III)I:0" ["tricky.TernaryNestedKt#median3(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0") "tricky.TernaryNestedKt#median3(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNestedKt#median3(III)I") (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0") (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNestedKt#median3(III)I" (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNestedKt#median3(III)I" (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNestedKt#median3(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNestedKt#median3(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNestedKt#median3(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0") "tricky.TernaryNestedKt#median3(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0") (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#median3(III)I:0") "tricky.TernaryNestedKt#median3(III)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryNestedKt#median3(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNestedKt#sign(I)I"

achates_tv_active_leaf "active:tricky.TernaryNestedKt#sign(I)I:0" ["tricky.TernaryNestedKt#sign(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0") "tricky.TernaryNestedKt#sign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNestedKt#sign(I)I") (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0") (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNestedKt#sign(I)I" (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNestedKt#sign(I)I" (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNestedKt#sign(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNestedKt#sign(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNestedKt#sign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0") "tricky.TernaryNestedKt#sign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0") (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#sign(I)I:0") "tricky.TernaryNestedKt#sign(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryNestedKt#sign(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNestedKt#signLong(J)J"

achates_tv_active_leaf "active:tricky.TernaryNestedKt#signLong(J)J:0" ["tricky.TernaryNestedKt#signLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0") "tricky.TernaryNestedKt#signLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNestedKt#signLong(J)J") (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0") (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNestedKt#signLong(J)J" (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNestedKt#signLong(J)J" (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNestedKt#signLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNestedKt#signLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNestedKt#signLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0") "tricky.TernaryNestedKt#signLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0") (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNestedKt#signLong(J)J:0") "tricky.TernaryNestedKt#signLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryNestedKt#signLong(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNestedKt#armsNested(ZZIII)I" _root_.tricky.TernaryNestedKt.armsNested

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNestedKt#bucket(I)I" _root_.tricky.TernaryNestedKt.bucket

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNestedKt#clampRange(III)I" _root_.tricky.TernaryNestedKt.clampRange

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNestedKt#fourWay(II)I" _root_.tricky.TernaryNestedKt.fourWay

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNestedKt#median3(III)I" _root_.tricky.TernaryNestedKt.median3

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNestedKt#sign(I)I" _root_.tricky.TernaryNestedKt.sign

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNestedKt#signLong(J)J" _root_.tricky.TernaryNestedKt.signLong

-- tv-method: "tricky.TernaryNestedKt#armsNested(ZZIII)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.TernaryNestedKt.armsNested.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNestedKt#armsNested(ZZIII)I" _root_.tricky.TernaryNestedKt.armsNested [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryNestedKt#bucket(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryNestedKt.bucket.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNestedKt#bucket(I)I" _root_.tricky.TernaryNestedKt.bucket [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryNestedKt#clampRange(III)I"
-- tv-kinds: cond.cmp,expr.load,op.icmpge,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryNestedKt.clampRange.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNestedKt#clampRange(III)I" _root_.tricky.TernaryNestedKt.clampRange [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryNestedKt#fourWay(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryNestedKt.fourWay.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNestedKt#fourWay(II)I" _root_.tricky.TernaryNestedKt.fourWay [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryNestedKt#median3(III)I"
-- tv-kinds: cond.cmp,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryNestedKt.median3.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNestedKt#median3(III)I" _root_.tricky.TernaryNestedKt.median3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryNestedKt#sign(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryNestedKt.sign.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNestedKt#sign(I)I" _root_.tricky.TernaryNestedKt.sign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryNestedKt#signLong(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.icmple,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryNestedKt.signLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNestedKt#signLong(J)J" _root_.tricky.TernaryNestedKt.signLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
