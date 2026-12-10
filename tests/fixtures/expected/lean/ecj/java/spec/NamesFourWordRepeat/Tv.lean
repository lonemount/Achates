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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I"

achates_tv_active_leaf "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0" ["spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0") "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0") "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I:0") "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I"

achates_tv_active_leaf "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0" ["spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0") "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0") "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I:0") "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J"

achates_tv_active_leaf "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0" ["spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0") "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0") "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J:0") "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I"

achates_tv_active_leaf "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0" ["spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0") "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0") "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I:0") "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I"

achates_tv_active_leaf "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0" ["spec.NamesFourWordRepeat#\x73orry\x73orry(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0") "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0") "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x73orry\x73orry(I)I:0") "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I"

achates_tv_active_leaf "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0" ["spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0") "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0") "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I:0") "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I"

achates_tv_active_leaf "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0" ["spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0") "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I" (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0") "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I:0") "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I" _root_.spec.NamesFourWordRepeat.Un_safeUN_SAFEun_safe

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I" _root_.spec.NamesFourWordRepeat.ax_iomax_iom

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J" _root_.spec.NamesFourWordRepeat.im_plemented_byIm_plemented_by

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I" _root_.spec.NamesFourWordRepeat.so_rryAx_iomUn_safeIm_plemented_by

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I" _root_.spec.NamesFourWordRepeat.so_rryso_rry

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I" _root_.spec.NamesFourWordRepeat.un_safeSo_rryAx_iom

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I" _root_.spec.NamesFourWordRepeat.un_safeun_safe

-- tv-method: "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesFourWordRepeat.Un_safeUN_SAFEun_safe.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordRepeat#\x55nsafe\x55NSAFE\x75nsafe(I)I" _root_.spec.NamesFourWordRepeat.Un_safeUN_SAFEun_safe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesFourWordRepeat.ax_iomax_iom.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordRepeat#\x61xiom\x61xiom(I)I" _root_.spec.NamesFourWordRepeat.ax_iomax_iom [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesFourWordRepeat.im_plemented_byIm_plemented_by.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordRepeat#\x69mplemented_by\x49mplemented_by(J)J" _root_.spec.NamesFourWordRepeat.im_plemented_byIm_plemented_by [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesFourWordRepeat.so_rryAx_iomUn_safeIm_plemented_by.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x41xiom\x55nsafe\x49mplemented_by(II)I" _root_.spec.NamesFourWordRepeat.so_rryAx_iomUn_safeIm_plemented_by [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesFourWordRepeat.so_rryso_rry.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordRepeat#\x73orry\x73orry(I)I" _root_.spec.NamesFourWordRepeat.so_rryso_rry [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesFourWordRepeat.un_safeSo_rryAx_iom.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x53orry\x41xiom(II)I" _root_.spec.NamesFourWordRepeat.un_safeSo_rryAx_iom [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesFourWordRepeat.un_safeun_safe.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordRepeat#\x75nsafe\x75nsafe(I)I" _root_.spec.NamesFourWordRepeat.un_safeun_safe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
