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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x41xiomMethod#\x41XIOM(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x41xiomMethod#\x41xiom(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x41xiomMethod#\x49mplemented_By(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x41xiomMethod#an\x41xiomOf(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x41xiomMethod#\x61xiom(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x41xiomMethod#\x61xiomDiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x41xiomMethod#implementedBy(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x41xiomMethod#\x69mplemented_by(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x41xiomMethod#\x41XIOM(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x41xiomMethod#\x41xiom(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x41xiomMethod#\x49mplemented_By(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x41xiomMethod#an\x41xiomOf(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x41xiomMethod#\x61xiom(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x41xiomMethod#\x61xiomDiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x41xiomMethod#implementedBy(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x41xiomMethod#\x69mplemented_by(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x41xiomMethod#\x41XIOM(I)I"

achates_tv_active_leaf "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0" ["spec.Names\x41xiomMethod#\x41XIOM(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0") "spec.Names\x41xiomMethod#\x41XIOM(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x41xiomMethod#\x41XIOM(I)I") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x41xiomMethod#\x41XIOM(I)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x41xiomMethod#\x41XIOM(I)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x41XIOM(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x41XIOM(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x41xiomMethod#\x41XIOM(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0") "spec.Names\x41xiomMethod#\x41XIOM(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41XIOM(I)I:0") "spec.Names\x41xiomMethod#\x41XIOM(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x41xiomMethod#\x41XIOM(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x41xiomMethod#\x41xiom(I)I"

achates_tv_active_leaf "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0" ["spec.Names\x41xiomMethod#\x41xiom(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0") "spec.Names\x41xiomMethod#\x41xiom(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x41xiomMethod#\x41xiom(I)I") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x41xiomMethod#\x41xiom(I)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x41xiomMethod#\x41xiom(I)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x41xiom(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x41xiom(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x41xiomMethod#\x41xiom(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0") "spec.Names\x41xiomMethod#\x41xiom(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x41xiom(I)I:0") "spec.Names\x41xiomMethod#\x41xiom(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x41xiomMethod#\x41xiom(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x41xiomMethod#\x49mplemented_By(I)I"

achates_tv_active_leaf "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0" ["spec.Names\x41xiomMethod#\x49mplemented_By(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0") "spec.Names\x41xiomMethod#\x49mplemented_By(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x41xiomMethod#\x49mplemented_By(I)I") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x41xiomMethod#\x49mplemented_By(I)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x41xiomMethod#\x49mplemented_By(I)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x49mplemented_By(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x49mplemented_By(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x41xiomMethod#\x49mplemented_By(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0") "spec.Names\x41xiomMethod#\x49mplemented_By(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x49mplemented_By(I)I:0") "spec.Names\x41xiomMethod#\x49mplemented_By(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x41xiomMethod#\x49mplemented_By(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x41xiomMethod#an\x41xiomOf(II)I"

achates_tv_active_leaf "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0" ["spec.Names\x41xiomMethod#an\x41xiomOf(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0") "spec.Names\x41xiomMethod#an\x41xiomOf(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x41xiomMethod#an\x41xiomOf(II)I") (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x41xiomMethod#an\x41xiomOf(II)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x41xiomMethod#an\x41xiomOf(II)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x41xiomMethod#an\x41xiomOf(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x41xiomMethod#an\x41xiomOf(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x41xiomMethod#an\x41xiomOf(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0") "spec.Names\x41xiomMethod#an\x41xiomOf(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#an\x41xiomOf(II)I:0") "spec.Names\x41xiomMethod#an\x41xiomOf(II)I"

achates_tv_words _root_.Ir.doc "spec.Names\x41xiomMethod#an\x41xiomOf(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiom(I)I"

achates_tv_active_leaf "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0" ["spec.Names\x41xiomMethod#\x61xiom(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0") "spec.Names\x41xiomMethod#\x61xiom(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiom(I)I") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiom(I)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiom(I)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiom(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiom(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiom(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0") "spec.Names\x41xiomMethod#\x61xiom(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiom(I)I:0") "spec.Names\x41xiomMethod#\x61xiom(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiom(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiomDiv(II)I"

achates_tv_active_leaf "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0" ["spec.Names\x41xiomMethod#\x61xiomDiv(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0") "spec.Names\x41xiomMethod#\x61xiomDiv(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiomDiv(II)I") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiomDiv(II)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiomDiv(II)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiomDiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiomDiv(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiomDiv(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0") "spec.Names\x41xiomMethod#\x61xiomDiv(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x61xiomDiv(II)I:0") "spec.Names\x41xiomMethod#\x61xiomDiv(II)I"

achates_tv_words _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiomDiv(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x41xiomMethod#implementedBy(I)I"

achates_tv_active_leaf "active:spec.Names\x41xiomMethod#implementedBy(I)I:0" ["spec.Names\x41xiomMethod#implementedBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0") "spec.Names\x41xiomMethod#implementedBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x41xiomMethod#implementedBy(I)I") (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x41xiomMethod#implementedBy(I)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x41xiomMethod#implementedBy(I)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x41xiomMethod#implementedBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x41xiomMethod#implementedBy(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x41xiomMethod#implementedBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0") "spec.Names\x41xiomMethod#implementedBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#implementedBy(I)I:0") "spec.Names\x41xiomMethod#implementedBy(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x41xiomMethod#implementedBy(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by(I)I"

achates_tv_active_leaf "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0" ["spec.Names\x41xiomMethod#\x69mplemented_by(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0") "spec.Names\x41xiomMethod#\x69mplemented_by(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by(I)I") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by(I)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by(I)I" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0") "spec.Names\x41xiomMethod#\x69mplemented_by(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by(I)I:0") "spec.Names\x41xiomMethod#\x69mplemented_by(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J"

achates_tv_active_leaf "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0" ["spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0") "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J" (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0") "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J:0") "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J"

achates_tv_words _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x41xiomMethod#\x41XIOM(I)I" _root_.spec.NamesAx_iomMethod.AX_IOM

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x41xiomMethod#\x41xiom(I)I" _root_.spec.NamesAx_iomMethod.Ax_iom

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x41xiomMethod#\x49mplemented_By(I)I" _root_.spec.NamesAx_iomMethod.Im_plemented_By

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x41xiomMethod#an\x41xiomOf(II)I" _root_.spec.NamesAx_iomMethod.anAx_iomOf

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiom(I)I" _root_.spec.NamesAx_iomMethod.ax_iom

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiomDiv(II)I" _root_.spec.NamesAx_iomMethod.ax_iomDiv

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x41xiomMethod#implementedBy(I)I" _root_.spec.NamesAx_iomMethod.implementedBy

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by(I)I" _root_.spec.NamesAx_iomMethod.im_plemented_by

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J" _root_.spec.NamesAx_iomMethod.im_plemented_by_rem

-- tv-method: "spec.Names\x41xiomMethod#\x41XIOM(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesAx_iomMethod.AX_IOM.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x41xiomMethod#\x41XIOM(I)I" _root_.spec.NamesAx_iomMethod.AX_IOM [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x41xiomMethod#\x41xiom(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesAx_iomMethod.Ax_iom.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x41xiomMethod#\x41xiom(I)I" _root_.spec.NamesAx_iomMethod.Ax_iom [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x41xiomMethod#\x49mplemented_By(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesAx_iomMethod.Im_plemented_By.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x41xiomMethod#\x49mplemented_By(I)I" _root_.spec.NamesAx_iomMethod.Im_plemented_By [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x41xiomMethod#an\x41xiomOf(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesAx_iomMethod.anAx_iomOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x41xiomMethod#an\x41xiomOf(II)I" _root_.spec.NamesAx_iomMethod.anAx_iomOf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x41xiomMethod#\x61xiom(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesAx_iomMethod.ax_iom.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiom(I)I" _root_.spec.NamesAx_iomMethod.ax_iom [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x41xiomMethod#\x61xiomDiv(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesAx_iomMethod.ax_iomDiv.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x41xiomMethod#\x61xiomDiv(II)I" _root_.spec.NamesAx_iomMethod.ax_iomDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x41xiomMethod#implementedBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesAx_iomMethod.implementedBy.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x41xiomMethod#implementedBy(I)I" _root_.spec.NamesAx_iomMethod.implementedBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x41xiomMethod#\x69mplemented_by(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesAx_iomMethod.im_plemented_by.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by(I)I" _root_.spec.NamesAx_iomMethod.im_plemented_by [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesAx_iomMethod.im_plemented_by_rem.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x41xiomMethod#\x69mplemented_by_rem(JJ)J" _root_.spec.NamesAx_iomMethod.im_plemented_by_rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
