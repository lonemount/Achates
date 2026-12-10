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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#byteArg(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#caller1([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#caller2(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#caller3(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#caller4(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#caller5([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#caller6([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#flag(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#mk(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Calls#plain(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#byteArg(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller1([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller2(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller3(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller4(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller5([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller6([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#fill([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#flag(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#mk(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#plain(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls#byteArg(B)I"

achates_tv_active_leaf "active:review.Calls#byteArg(B)I:0" ["review.Calls#byteArg(B)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#byteArg(B)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls#byteArg(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#byteArg(B)I:0") "review.Calls#byteArg(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#byteArg(B)I") (achates_tv_active% "active:review.Calls#byteArg(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#byteArg(B)I:0") (achates_tv_active% "active:review.Calls#byteArg(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#byteArg(B)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#byteArg(B)I" (achates_tv_active% "active:review.Calls#byteArg(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#byteArg(B)I" (achates_tv_active% "active:review.Calls#byteArg(B)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls#byteArg(B)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#byteArg(B)I"

achates_tv_route_record _root_.Ir.doc "review.Calls#byteArg(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#byteArg(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#byteArg(B)I:0") "review.Calls#byteArg(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#byteArg(B)I:0") (achates_tv_active% "active:review.Calls#byteArg(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#byteArg(B)I:0") "review.Calls#byteArg(B)I"

achates_tv_words _root_.Ir.doc "review.Calls#byteArg(B)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls#caller1([I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls#caller1([I)I" "review.Calls#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#caller1([I)I" "review.Calls#caller1([I)I" "review.Calls#fill([II)V"

achates_tv_active_leaf "active:review.Calls#caller1([I)I:0" ["review.Calls#caller1([I)I", "review.Calls#fill([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller1([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller1([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls#caller1([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls#caller1([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller1([I)I:0") "review.Calls#caller1([I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller1([I)I:0") "review.Calls#fill([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#caller1([I)I") (achates_tv_active% "active:review.Calls#caller1([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#fill([II)V") (achates_tv_active% "active:review.Calls#caller1([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller1([I)I:0") (achates_tv_active% "active:review.Calls#caller1([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller1([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#caller1([I)I" (achates_tv_active% "active:review.Calls#caller1([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#caller1([I)I" (achates_tv_active% "active:review.Calls#caller1([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls#caller1([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#caller1([I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls#caller1([I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls#fill([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller1([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller1([I)I:0") "review.Calls#caller1([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller1([I)I:0") "review.Calls#fill([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller1([I)I:0") (achates_tv_active% "active:review.Calls#caller1([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller1([I)I:0") "review.Calls#caller1([I)I"

achates_tv_words _root_.Ir.doc "review.Calls#caller1([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls#caller2(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls#caller2(I)I" "review.Calls#mk(I)[I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#caller2(I)I" "review.Calls#caller2(I)I" "review.Calls#mk(I)[I"

achates_tv_active_leaf "active:review.Calls#caller2(I)I:0" ["review.Calls#caller2(I)I", "review.Calls#mk(I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller2(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller2(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls#caller2(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls#caller2(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller2(I)I:0") "review.Calls#caller2(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller2(I)I:0") "review.Calls#mk(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#caller2(I)I") (achates_tv_active% "active:review.Calls#caller2(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#mk(I)[I") (achates_tv_active% "active:review.Calls#caller2(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller2(I)I:0") (achates_tv_active% "active:review.Calls#caller2(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller2(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#caller2(I)I" (achates_tv_active% "active:review.Calls#caller2(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#caller2(I)I" (achates_tv_active% "active:review.Calls#caller2(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls#caller2(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#caller2(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls#caller2(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls#mk(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller2(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller2(I)I:0") "review.Calls#caller2(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller2(I)I:0") "review.Calls#mk(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller2(I)I:0") (achates_tv_active% "active:review.Calls#caller2(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller2(I)I:0") "review.Calls#caller2(I)I"

achates_tv_words _root_.Ir.doc "review.Calls#caller2(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls#caller3(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls#caller3(I)I" "review.Calls#byteArg(B)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#caller3(I)I" "review.Calls#caller3(I)I" "review.Calls#byteArg(B)I"

achates_tv_active_leaf "active:review.Calls#caller3(I)I:0" ["review.Calls#byteArg(B)I", "review.Calls#caller3(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller3(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller3(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls#caller3(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls#caller3(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller3(I)I:0") "review.Calls#byteArg(B)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller3(I)I:0") "review.Calls#caller3(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#byteArg(B)I") (achates_tv_active% "active:review.Calls#caller3(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#caller3(I)I") (achates_tv_active% "active:review.Calls#caller3(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller3(I)I:0") (achates_tv_active% "active:review.Calls#caller3(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller3(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#caller3(I)I" (achates_tv_active% "active:review.Calls#caller3(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#caller3(I)I" (achates_tv_active% "active:review.Calls#caller3(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls#caller3(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#caller3(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls#caller3(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller3(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller3(I)I:0") "review.Calls#byteArg(B)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller3(I)I:0") "review.Calls#caller3(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller3(I)I:0") (achates_tv_active% "active:review.Calls#caller3(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller3(I)I:0") "review.Calls#caller3(I)I"

achates_tv_words _root_.Ir.doc "review.Calls#caller3(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls#caller4(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls#caller4(I)I" "review.Calls#flag(Z)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#caller4(I)I" "review.Calls#caller4(I)I" "review.Calls#flag(Z)I"

achates_tv_active_leaf "active:review.Calls#caller4(I)I:0" ["review.Calls#caller4(I)I", "review.Calls#flag(Z)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller4(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller4(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls#caller4(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls#caller4(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller4(I)I:0") "review.Calls#caller4(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller4(I)I:0") "review.Calls#flag(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#caller4(I)I") (achates_tv_active% "active:review.Calls#caller4(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#flag(Z)I") (achates_tv_active% "active:review.Calls#caller4(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller4(I)I:0") (achates_tv_active% "active:review.Calls#caller4(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller4(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#caller4(I)I" (achates_tv_active% "active:review.Calls#caller4(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#caller4(I)I" (achates_tv_active% "active:review.Calls#caller4(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls#caller4(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#caller4(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls#caller4(I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls#flag(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller4(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller4(I)I:0") "review.Calls#caller4(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller4(I)I:0") "review.Calls#flag(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller4(I)I:0") (achates_tv_active% "active:review.Calls#caller4(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller4(I)I:0") "review.Calls#caller4(I)I"

achates_tv_words _root_.Ir.doc "review.Calls#caller4(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls#caller5([I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls#caller5([I)I" "review.Calls#plain(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#caller5([I)I" "review.Calls#caller5([I)I" "review.Calls#plain(I)I"

achates_tv_active_leaf "active:review.Calls#caller5([I)I:0" ["review.Calls#caller5([I)I", "review.Calls#plain(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller5([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller5([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Calls#caller5([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Calls#caller5([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller5([I)I:0") "review.Calls#caller5([I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller5([I)I:0") "review.Calls#plain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#caller5([I)I") (achates_tv_active% "active:review.Calls#caller5([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#plain(I)I") (achates_tv_active% "active:review.Calls#caller5([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller5([I)I:0") (achates_tv_active% "active:review.Calls#caller5([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller5([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#caller5([I)I" (achates_tv_active% "active:review.Calls#caller5([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#caller5([I)I" (achates_tv_active% "active:review.Calls#caller5([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls#caller5([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#caller5([I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls#caller5([I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls#plain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller5([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller5([I)I:0") "review.Calls#caller5([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller5([I)I:0") "review.Calls#plain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller5([I)I:0") (achates_tv_active% "active:review.Calls#caller5([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller5([I)I:0") "review.Calls#caller5([I)I"

achates_tv_words _root_.Ir.doc "review.Calls#caller5([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls#caller6([I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls#caller6([I)I" "review.Calls#caller5([I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#caller6([I)I" "review.Calls#caller6([I)I" "review.Calls#caller5([I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Calls#caller6([I)I" "review.Calls#plain(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Calls#caller6([I)I" "review.Calls#caller6([I)I" "review.Calls#plain(I)I"

achates_tv_active_leaf "active:review.Calls#caller6([I)I:0" ["review.Calls#caller5([I)I", "review.Calls#caller6([I)I", "review.Calls#plain(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller6([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller6([I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Calls#caller6([I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls#caller6([I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls#caller6([I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Calls#caller6([I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Calls#caller6([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller6([I)I:0") "review.Calls#caller5([I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller6([I)I:0") "review.Calls#caller6([I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Calls#caller6([I)I:0") "review.Calls#plain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#caller5([I)I") (achates_tv_active% "active:review.Calls#caller6([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#caller6([I)I") (achates_tv_active% "active:review.Calls#caller6([I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#plain(I)I") (achates_tv_active% "active:review.Calls#caller6([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller6([I)I:0") (achates_tv_active% "active:review.Calls#caller6([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller6([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#caller6([I)I" (achates_tv_active% "active:review.Calls#caller6([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#caller6([I)I" (achates_tv_active% "active:review.Calls#caller6([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls#caller6([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#caller6([I)I"

achates_tv_route_record _root_.Ir.doc "review.Calls#caller6([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller6([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller6([I)I:0") "review.Calls#caller5([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller6([I)I:0") "review.Calls#caller6([I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller6([I)I:0") "review.Calls#plain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller6([I)I:0") (achates_tv_active% "active:review.Calls#caller6([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#caller6([I)I:0") "review.Calls#caller6([I)I"

achates_tv_words _root_.Ir.doc "review.Calls#caller6([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls#fill([II)V"

achates_tv_active_leaf "active:review.Calls#fill([II)V:0" ["review.Calls#fill([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#fill([II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls#fill([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#fill([II)V:0") "review.Calls#fill([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#fill([II)V") (achates_tv_active% "active:review.Calls#fill([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#fill([II)V:0") (achates_tv_active% "active:review.Calls#fill([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#fill([II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#fill([II)V" (achates_tv_active% "active:review.Calls#fill([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#fill([II)V" (achates_tv_active% "active:review.Calls#fill([II)V:0")

achates_tv_reads _root_.Ir.doc "review.Calls#fill([II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#fill([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#fill([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#fill([II)V:0") "review.Calls#fill([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#fill([II)V:0") (achates_tv_active% "active:review.Calls#fill([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#fill([II)V:0") "review.Calls#fill([II)V"

achates_tv_words _root_.Ir.doc "review.Calls#fill([II)V"

achates_tv_activation_root _root_.Ir.doc "review.Calls#flag(Z)I"

achates_tv_active_leaf "active:review.Calls#flag(Z)I:0" ["review.Calls#flag(Z)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#flag(Z)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls#flag(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#flag(Z)I:0") "review.Calls#flag(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#flag(Z)I") (achates_tv_active% "active:review.Calls#flag(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#flag(Z)I:0") (achates_tv_active% "active:review.Calls#flag(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#flag(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#flag(Z)I" (achates_tv_active% "active:review.Calls#flag(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#flag(Z)I" (achates_tv_active% "active:review.Calls#flag(Z)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls#flag(Z)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#flag(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#flag(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#flag(Z)I:0") "review.Calls#flag(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#flag(Z)I:0") (achates_tv_active% "active:review.Calls#flag(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#flag(Z)I:0") "review.Calls#flag(Z)I"

achates_tv_words _root_.Ir.doc "review.Calls#flag(Z)I"

achates_tv_activation_root _root_.Ir.doc "review.Calls#mk(I)[I"

achates_tv_active_leaf "active:review.Calls#mk(I)[I:0" ["review.Calls#mk(I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#mk(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls#mk(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#mk(I)[I:0") "review.Calls#mk(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#mk(I)[I") (achates_tv_active% "active:review.Calls#mk(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#mk(I)[I:0") (achates_tv_active% "active:review.Calls#mk(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#mk(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#mk(I)[I" (achates_tv_active% "active:review.Calls#mk(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#mk(I)[I" (achates_tv_active% "active:review.Calls#mk(I)[I:0")

achates_tv_reads _root_.Ir.doc "review.Calls#mk(I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#mk(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#mk(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#mk(I)[I:0") "review.Calls#mk(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#mk(I)[I:0") (achates_tv_active% "active:review.Calls#mk(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#mk(I)[I:0") "review.Calls#mk(I)[I"

achates_tv_words _root_.Ir.doc "review.Calls#mk(I)[I"

achates_tv_activation_root _root_.Ir.doc "review.Calls#plain(I)I"

achates_tv_active_leaf "active:review.Calls#plain(I)I:0" ["review.Calls#plain(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Calls#plain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Calls#plain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Calls#plain(I)I:0") "review.Calls#plain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Calls#plain(I)I") (achates_tv_active% "active:review.Calls#plain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#plain(I)I:0") (achates_tv_active% "active:review.Calls#plain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#plain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Calls#plain(I)I" (achates_tv_active% "active:review.Calls#plain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Calls#plain(I)I" (achates_tv_active% "active:review.Calls#plain(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Calls#plain(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Calls#plain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#plain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#plain(I)I:0") "review.Calls#plain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#plain(I)I:0") (achates_tv_active% "active:review.Calls#plain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Calls#plain(I)I:0") "review.Calls#plain(I)I"

achates_tv_words _root_.Ir.doc "review.Calls#plain(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.fill.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Calls.fill.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Calls.fill.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#byteArg(B)I" _root_.review.Calls.byteArg

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#caller1([I)I" _root_.review.Calls.caller1

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#caller2(I)I" _root_.review.Calls.caller2

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#caller3(I)I" _root_.review.Calls.caller3

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#caller4(I)I" _root_.review.Calls.caller4

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#caller5([I)I" _root_.review.Calls.caller5

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#caller6([I)I" _root_.review.Calls.caller6

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#fill([II)V" _root_.review.Calls.fill

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#flag(Z)I" _root_.review.Calls.flag

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#mk(I)[I" _root_.review.Calls.mk

achates_tv_scalar_entry _root_.Ir.doc "review.Calls#plain(I)I" _root_.review.Calls.plain

-- tv-method: "review.Calls#byteArg(B)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem review.Calls.byteArg.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#byteArg(B)I" _root_.review.Calls.byteArg [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#fill([II)V" _root_.review.Calls.fill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#fill([II)V" _root_.review.Calls.fill _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#fill([II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Calls.fill.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#fill([II)V" _root_.review.Calls.fill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller1([I)I" _root_.review.Calls.caller1 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller1([I)I" _root_.review.Calls.caller1 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#caller1([I)I"
-- tv-kinds: call.static,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Calls.caller1.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#caller1([I)I" _root_.review.Calls.caller1 [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#mk(I)[I" _root_.review.Calls.mk _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#mk(I)[I" _root_.review.Calls.mk _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#mk(I)[I"
-- tv-kinds: expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Calls.mk.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#mk(I)[I" _root_.review.Calls.mk [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller2(I)I" _root_.review.Calls.caller2 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller2(I)I" _root_.review.Calls.caller2 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#caller2(I)I"
-- tv-kinds: call.static,expr.alen,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Calls.caller2.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#caller2(I)I" _root_.review.Calls.caller2 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls#caller3(I)I"
-- tv-kinds: call.static,expr.conv,expr.load,op.i2b,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls.caller3.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#caller3(I)I" _root_.review.Calls.caller3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls#flag(Z)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Calls.flag.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#flag(Z)I" _root_.review.Calls.flag [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls#caller4(I)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls.caller4.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#caller4(I)I" _root_.review.Calls.caller4 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Calls#plain(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Calls.plain.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#plain(I)I" _root_.review.Calls.plain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller5([I)I" _root_.review.Calls.caller5 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller5([I)I" _root_.review.Calls.caller5 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#caller5([I)I"
-- tv-kinds: call.static,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Calls.caller5.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#caller5([I)I" _root_.review.Calls.caller5 [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller6([I)I" _root_.review.Calls.caller6 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Calls#caller6([I)I" _root_.review.Calls.caller6 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Calls#caller6([I)I"
-- tv-kinds: call.static,expr.alen,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Calls.caller6.tv : _root_.Sem.tv _root_.Ir.doc "review.Calls#caller6([I)I" _root_.review.Calls.caller6 [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
