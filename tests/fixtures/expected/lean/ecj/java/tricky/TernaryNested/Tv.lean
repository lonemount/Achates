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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNested#armsNested(ZZIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNested#bucket(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNested#clampRange(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNested#fourWay(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNested#median3(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNested#sign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryNested#signLong(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNested#armsNested(ZZIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNested#bucket(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNested#clampRange(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNested#fourWay(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNested#median3(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNested#sign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryNested#signLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNested#armsNested(ZZIII)I"

achates_tv_active_leaf "active:tricky.TernaryNested#armsNested(ZZIII)I:0" ["tricky.TernaryNested#armsNested(ZZIII)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0") "tricky.TernaryNested#armsNested(ZZIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNested#armsNested(ZZIII)I") (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0") (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNested#armsNested(ZZIII)I" (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNested#armsNested(ZZIII)I" (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNested#armsNested(ZZIII)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNested#armsNested(ZZIII)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNested#armsNested(ZZIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0") "tricky.TernaryNested#armsNested(ZZIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0") (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#armsNested(ZZIII)I:0") "tricky.TernaryNested#armsNested(ZZIII)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryNested#armsNested(ZZIII)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNested#bucket(I)I"

achates_tv_active_leaf "active:tricky.TernaryNested#bucket(I)I:0" ["tricky.TernaryNested#bucket(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0") "tricky.TernaryNested#bucket(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNested#bucket(I)I") (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0") (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNested#bucket(I)I" (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNested#bucket(I)I" (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNested#bucket(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNested#bucket(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNested#bucket(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0") "tricky.TernaryNested#bucket(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0") (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#bucket(I)I:0") "tricky.TernaryNested#bucket(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryNested#bucket(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNested#clampRange(III)I"

achates_tv_active_leaf "active:tricky.TernaryNested#clampRange(III)I:0" ["tricky.TernaryNested#clampRange(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0") "tricky.TernaryNested#clampRange(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNested#clampRange(III)I") (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0") (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNested#clampRange(III)I" (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNested#clampRange(III)I" (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNested#clampRange(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNested#clampRange(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNested#clampRange(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0") "tricky.TernaryNested#clampRange(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0") (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#clampRange(III)I:0") "tricky.TernaryNested#clampRange(III)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryNested#clampRange(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNested#fourWay(II)I"

achates_tv_active_leaf "active:tricky.TernaryNested#fourWay(II)I:0" ["tricky.TernaryNested#fourWay(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0") "tricky.TernaryNested#fourWay(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNested#fourWay(II)I") (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0") (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNested#fourWay(II)I" (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNested#fourWay(II)I" (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNested#fourWay(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNested#fourWay(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNested#fourWay(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0") "tricky.TernaryNested#fourWay(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0") (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#fourWay(II)I:0") "tricky.TernaryNested#fourWay(II)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryNested#fourWay(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNested#median3(III)I"

achates_tv_active_leaf "active:tricky.TernaryNested#median3(III)I:0" ["tricky.TernaryNested#median3(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0") "tricky.TernaryNested#median3(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNested#median3(III)I") (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0") (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNested#median3(III)I" (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNested#median3(III)I" (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNested#median3(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNested#median3(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNested#median3(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0") "tricky.TernaryNested#median3(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0") (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#median3(III)I:0") "tricky.TernaryNested#median3(III)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryNested#median3(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNested#sign(I)I"

achates_tv_active_leaf "active:tricky.TernaryNested#sign(I)I:0" ["tricky.TernaryNested#sign(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0") "tricky.TernaryNested#sign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNested#sign(I)I") (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0") (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNested#sign(I)I" (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNested#sign(I)I" (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNested#sign(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNested#sign(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNested#sign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0") "tricky.TernaryNested#sign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0") (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#sign(I)I:0") "tricky.TernaryNested#sign(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryNested#sign(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryNested#signLong(J)J"

achates_tv_active_leaf "active:tricky.TernaryNested#signLong(J)J:0" ["tricky.TernaryNested#signLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0") "tricky.TernaryNested#signLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryNested#signLong(J)J") (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0") (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryNested#signLong(J)J" (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryNested#signLong(J)J" (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryNested#signLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryNested#signLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryNested#signLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0") "tricky.TernaryNested#signLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0") (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryNested#signLong(J)J:0") "tricky.TernaryNested#signLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.TernaryNested#signLong(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNested#armsNested(ZZIII)I" _root_.tricky.TernaryNested.armsNested

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNested#bucket(I)I" _root_.tricky.TernaryNested.bucket

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNested#clampRange(III)I" _root_.tricky.TernaryNested.clampRange

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNested#fourWay(II)I" _root_.tricky.TernaryNested.fourWay

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNested#median3(III)I" _root_.tricky.TernaryNested.median3

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNested#sign(I)I" _root_.tricky.TernaryNested.sign

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryNested#signLong(J)J" _root_.tricky.TernaryNested.signLong

-- tv-method: "tricky.TernaryNested#armsNested(ZZIII)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.TernaryNested.armsNested.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNested#armsNested(ZZIII)I" _root_.tricky.TernaryNested.armsNested [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryNested#bucket(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryNested.bucket.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNested#bucket(I)I" _root_.tricky.TernaryNested.bucket [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryNested#clampRange(III)I"
-- tv-kinds: cond.cmp,expr.load,op.icmpge,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryNested.clampRange.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNested#clampRange(III)I" _root_.tricky.TernaryNested.clampRange [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryNested#fourWay(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryNested.fourWay.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNested#fourWay(II)I" _root_.tricky.TernaryNested.fourWay [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryNested#median3(III)I"
-- tv-kinds: cond.cmp,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryNested.median3.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNested#median3(III)I" _root_.tricky.TernaryNested.median3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryNested#sign(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryNested.sign.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNested#sign(I)I" _root_.tricky.TernaryNested.sign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryNested#signLong(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.icmple,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.TernaryNested.signLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryNested#signLong(J)J" _root_.tricky.TernaryNested.signLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
