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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPreconditionKt#at([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPreconditionKt#dotPrefix([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPreconditionKt#filled(II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPreconditionKt#lastOf([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPreconditionKt#mean([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPreconditionKt#ratio(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPreconditionKt#sliceSum([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPreconditionKt#window([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoPreconditionKt#zeros(I)[J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#at([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#dotPrefix([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#filled(II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#lastOf([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#mean([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#ratio(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#sliceSum([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#window([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#zeros(I)[J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPreconditionKt#at([II)I"

achates_tv_active_leaf "active:tricky.AlgoPreconditionKt#at([II)I:0" ["tricky.AlgoPreconditionKt#at([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0") "tricky.AlgoPreconditionKt#at([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPreconditionKt#at([II)I") (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPreconditionKt#at([II)I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPreconditionKt#at([II)I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#at([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#at([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPreconditionKt#at([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0") "tricky.AlgoPreconditionKt#at([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#at([II)I:0") "tricky.AlgoPreconditionKt#at([II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPreconditionKt#at([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPreconditionKt#dotPrefix([I[I)I"

achates_tv_active_leaf "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0" ["tricky.AlgoPreconditionKt#dotPrefix([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0") "tricky.AlgoPreconditionKt#dotPrefix([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPreconditionKt#dotPrefix([I[I)I") (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPreconditionKt#dotPrefix([I[I)I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPreconditionKt#dotPrefix([I[I)I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#dotPrefix([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#dotPrefix([I[I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPreconditionKt#dotPrefix([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0") "tricky.AlgoPreconditionKt#dotPrefix([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#dotPrefix([I[I)I:0") "tricky.AlgoPreconditionKt#dotPrefix([I[I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPreconditionKt#dotPrefix([I[I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPreconditionKt#filled(II)[I"

achates_tv_active_leaf "active:tricky.AlgoPreconditionKt#filled(II)[I:0" ["tricky.AlgoPreconditionKt#filled(II)[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0") "tricky.AlgoPreconditionKt#filled(II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPreconditionKt#filled(II)[I") (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPreconditionKt#filled(II)[I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPreconditionKt#filled(II)[I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#filled(II)[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#filled(II)[I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPreconditionKt#filled(II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0") "tricky.AlgoPreconditionKt#filled(II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#filled(II)[I:0") "tricky.AlgoPreconditionKt#filled(II)[I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPreconditionKt#filled(II)[I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPreconditionKt#lastOf([J)J"

achates_tv_active_leaf "active:tricky.AlgoPreconditionKt#lastOf([J)J:0" ["tricky.AlgoPreconditionKt#lastOf([J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0") "tricky.AlgoPreconditionKt#lastOf([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPreconditionKt#lastOf([J)J") (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPreconditionKt#lastOf([J)J" (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPreconditionKt#lastOf([J)J" (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#lastOf([J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#lastOf([J)J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPreconditionKt#lastOf([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0") "tricky.AlgoPreconditionKt#lastOf([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#lastOf([J)J:0") "tricky.AlgoPreconditionKt#lastOf([J)J"

achates_tv_words _root_.Ir.doc "tricky.AlgoPreconditionKt#lastOf([J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPreconditionKt#mean([I)I"

achates_tv_active_leaf "active:tricky.AlgoPreconditionKt#mean([I)I:0" ["tricky.AlgoPreconditionKt#mean([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0") "tricky.AlgoPreconditionKt#mean([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPreconditionKt#mean([I)I") (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPreconditionKt#mean([I)I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPreconditionKt#mean([I)I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#mean([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#mean([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPreconditionKt#mean([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0") "tricky.AlgoPreconditionKt#mean([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#mean([I)I:0") "tricky.AlgoPreconditionKt#mean([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPreconditionKt#mean([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPreconditionKt#ratio(II)I"

achates_tv_active_leaf "active:tricky.AlgoPreconditionKt#ratio(II)I:0" ["tricky.AlgoPreconditionKt#ratio(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0") "tricky.AlgoPreconditionKt#ratio(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPreconditionKt#ratio(II)I") (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPreconditionKt#ratio(II)I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPreconditionKt#ratio(II)I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#ratio(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#ratio(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPreconditionKt#ratio(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0") "tricky.AlgoPreconditionKt#ratio(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#ratio(II)I:0") "tricky.AlgoPreconditionKt#ratio(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPreconditionKt#ratio(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPreconditionKt#sliceSum([III)I"

achates_tv_active_leaf "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0" ["tricky.AlgoPreconditionKt#sliceSum([III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0") "tricky.AlgoPreconditionKt#sliceSum([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPreconditionKt#sliceSum([III)I") (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPreconditionKt#sliceSum([III)I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPreconditionKt#sliceSum([III)I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#sliceSum([III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#sliceSum([III)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPreconditionKt#sliceSum([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0") "tricky.AlgoPreconditionKt#sliceSum([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#sliceSum([III)I:0") "tricky.AlgoPreconditionKt#sliceSum([III)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPreconditionKt#sliceSum([III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPreconditionKt#window([III)I"

achates_tv_active_leaf "active:tricky.AlgoPreconditionKt#window([III)I:0" ["tricky.AlgoPreconditionKt#window([III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0") "tricky.AlgoPreconditionKt#window([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPreconditionKt#window([III)I") (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPreconditionKt#window([III)I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPreconditionKt#window([III)I" (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#window([III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#window([III)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPreconditionKt#window([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0") "tricky.AlgoPreconditionKt#window([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#window([III)I:0") "tricky.AlgoPreconditionKt#window([III)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoPreconditionKt#window([III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoPreconditionKt#zeros(I)[J"

achates_tv_active_leaf "active:tricky.AlgoPreconditionKt#zeros(I)[J:0" ["tricky.AlgoPreconditionKt#zeros(I)[J"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0") "tricky.AlgoPreconditionKt#zeros(I)[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoPreconditionKt#zeros(I)[J") (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoPreconditionKt#zeros(I)[J" (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoPreconditionKt#zeros(I)[J" (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#zeros(I)[J"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoPreconditionKt#zeros(I)[J"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoPreconditionKt#zeros(I)[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0") "tricky.AlgoPreconditionKt#zeros(I)[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0") (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoPreconditionKt#zeros(I)[J:0") "tricky.AlgoPreconditionKt#zeros(I)[J"

achates_tv_words _root_.Ir.doc "tricky.AlgoPreconditionKt#zeros(I)[J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPreconditionKt.dotPrefix.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPreconditionKt.dotPrefix.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPreconditionKt.dotPrefix.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPreconditionKt.filled.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPreconditionKt.filled.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPreconditionKt.filled.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPreconditionKt.mean.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPreconditionKt.mean.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPreconditionKt.mean.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPreconditionKt.sliceSum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPreconditionKt.sliceSum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPreconditionKt.sliceSum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPreconditionKt.window.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoPreconditionKt.window.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoPreconditionKt.window.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPreconditionKt#at([II)I" _root_.tricky.AlgoPreconditionKt.«at»

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPreconditionKt#dotPrefix([I[I)I" _root_.tricky.AlgoPreconditionKt.dotPrefix

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPreconditionKt#filled(II)[I" _root_.tricky.AlgoPreconditionKt.filled

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPreconditionKt#lastOf([J)J" _root_.tricky.AlgoPreconditionKt.lastOf

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPreconditionKt#mean([I)I" _root_.tricky.AlgoPreconditionKt.mean

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPreconditionKt#ratio(II)I" _root_.tricky.AlgoPreconditionKt.ratio

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPreconditionKt#sliceSum([III)I" _root_.tricky.AlgoPreconditionKt.sliceSum

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPreconditionKt#window([III)I" _root_.tricky.AlgoPreconditionKt.window

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoPreconditionKt#zeros(I)[J" _root_.tricky.AlgoPreconditionKt.zeros

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#at([II)I" _root_.tricky.AlgoPreconditionKt.«at» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#at([II)I" _root_.tricky.AlgoPreconditionKt.«at» _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPreconditionKt#at([II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoPreconditionKt.«at».tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPreconditionKt#at([II)I" _root_.tricky.AlgoPreconditionKt.«at» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#dotPrefix([I[I)I" _root_.tricky.AlgoPreconditionKt.dotPrefix _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#dotPrefix([I[I)I" _root_.tricky.AlgoPreconditionKt.dotPrefix _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPreconditionKt#dotPrefix([I[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoPreconditionKt.dotPrefix.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPreconditionKt#dotPrefix([I[I)I" _root_.tricky.AlgoPreconditionKt.dotPrefix [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#filled(II)[I" _root_.tricky.AlgoPreconditionKt.filled _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#filled(II)[I" _root_.tricky.AlgoPreconditionKt.filled _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPreconditionKt#filled(II)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoPreconditionKt.filled.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPreconditionKt#filled(II)[I" _root_.tricky.AlgoPreconditionKt.filled [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#lastOf([J)J" _root_.tricky.AlgoPreconditionKt.lastOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#lastOf([J)J" _root_.tricky.AlgoPreconditionKt.lastOf _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPreconditionKt#lastOf([J)J"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoPreconditionKt.lastOf.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPreconditionKt#lastOf([J)J" _root_.tricky.AlgoPreconditionKt.lastOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#mean([I)I" _root_.tricky.AlgoPreconditionKt.mean _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#mean([I)I" _root_.tricky.AlgoPreconditionKt.mean _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPreconditionKt#mean([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.l2i,op.ladd,op.ldiv,place.elem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoPreconditionKt.mean.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPreconditionKt#mean([I)I" _root_.tricky.AlgoPreconditionKt.mean [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoPreconditionKt#ratio(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoPreconditionKt.ratio.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPreconditionKt#ratio(II)I" _root_.tricky.AlgoPreconditionKt.ratio [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#sliceSum([III)I" _root_.tricky.AlgoPreconditionKt.sliceSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#sliceSum([III)I" _root_.tricky.AlgoPreconditionKt.sliceSum _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPreconditionKt#sliceSum([III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoPreconditionKt.sliceSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPreconditionKt#sliceSum([III)I" _root_.tricky.AlgoPreconditionKt.sliceSum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#window([III)I" _root_.tricky.AlgoPreconditionKt.window _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#window([III)I" _root_.tricky.AlgoPreconditionKt.window _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPreconditionKt#window([III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoPreconditionKt.window.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPreconditionKt#window([III)I" _root_.tricky.AlgoPreconditionKt.window [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#zeros(I)[J" _root_.tricky.AlgoPreconditionKt.zeros _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoPreconditionKt#zeros(I)[J" _root_.tricky.AlgoPreconditionKt.zeros _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoPreconditionKt#zeros(I)[J"
-- tv-kinds: expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoPreconditionKt.zeros.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoPreconditionKt#zeros(I)[J" _root_.tricky.AlgoPreconditionKt.zeros [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
