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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "Bridge.Entry#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "_.B#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "_hyg.A#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "_root_.A#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "\x61xiom.\x69mplemented_by#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "end.fun#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p$q.R#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Main#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesPackageWords#plain(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "\x75nsafe.\x73orry#f(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "Bridge.Entry#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "_.B#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "_hyg.A#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "_root_.A#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "\x61xiom.\x69mplemented_by#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "end.fun#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p$q.R#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Main#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesPackageWords#plain(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "\x75nsafe.\x73orry#f(II)I"

achates_tv_activation_root _root_.Ir.doc "Bridge.Entry#f(II)I"

achates_tv_active_leaf "active:Bridge.Entry#f(II)I:0" ["Bridge.Entry#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:Bridge.Entry#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:Bridge.Entry#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:Bridge.Entry#f(II)I:0") "Bridge.Entry#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "Bridge.Entry#f(II)I") (achates_tv_active% "active:Bridge.Entry#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Bridge.Entry#f(II)I:0") (achates_tv_active% "active:Bridge.Entry#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Bridge.Entry#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "Bridge.Entry#f(II)I" (achates_tv_active% "active:Bridge.Entry#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "Bridge.Entry#f(II)I" (achates_tv_active% "active:Bridge.Entry#f(II)I:0")

achates_tv_reads _root_.Ir.doc "Bridge.Entry#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "Bridge.Entry#f(II)I"

achates_tv_route_record _root_.Ir.doc "Bridge.Entry#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Bridge.Entry#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Bridge.Entry#f(II)I:0") "Bridge.Entry#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Bridge.Entry#f(II)I:0") (achates_tv_active% "active:Bridge.Entry#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:Bridge.Entry#f(II)I:0") "Bridge.Entry#f(II)I"

achates_tv_words _root_.Ir.doc "Bridge.Entry#f(II)I"

achates_tv_activation_root _root_.Ir.doc "_.B#f(I)I"

achates_tv_active_leaf "active:_.B#f(I)I:0" ["_.B#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:_.B#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:_.B#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:_.B#f(I)I:0") "_.B#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "_.B#f(I)I") (achates_tv_active% "active:_.B#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_.B#f(I)I:0") (achates_tv_active% "active:_.B#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_.B#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "_.B#f(I)I" (achates_tv_active% "active:_.B#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "_.B#f(I)I" (achates_tv_active% "active:_.B#f(I)I:0")

achates_tv_reads _root_.Ir.doc "_.B#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "_.B#f(I)I"

achates_tv_route_record _root_.Ir.doc "_.B#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_.B#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_.B#f(I)I:0") "_.B#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_.B#f(I)I:0") (achates_tv_active% "active:_.B#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_.B#f(I)I:0") "_.B#f(I)I"

achates_tv_words _root_.Ir.doc "_.B#f(I)I"

achates_tv_activation_root _root_.Ir.doc "_hyg.A#f(II)I"

achates_tv_active_leaf "active:_hyg.A#f(II)I:0" ["_hyg.A#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:_hyg.A#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:_hyg.A#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:_hyg.A#f(II)I:0") "_hyg.A#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "_hyg.A#f(II)I") (achates_tv_active% "active:_hyg.A#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_hyg.A#f(II)I:0") (achates_tv_active% "active:_hyg.A#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_hyg.A#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "_hyg.A#f(II)I" (achates_tv_active% "active:_hyg.A#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "_hyg.A#f(II)I" (achates_tv_active% "active:_hyg.A#f(II)I:0")

achates_tv_reads _root_.Ir.doc "_hyg.A#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "_hyg.A#f(II)I"

achates_tv_route_record _root_.Ir.doc "_hyg.A#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_hyg.A#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_hyg.A#f(II)I:0") "_hyg.A#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_hyg.A#f(II)I:0") (achates_tv_active% "active:_hyg.A#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_hyg.A#f(II)I:0") "_hyg.A#f(II)I"

achates_tv_words _root_.Ir.doc "_hyg.A#f(II)I"

achates_tv_activation_root _root_.Ir.doc "_root_.A#f(II)I"

achates_tv_active_leaf "active:_root_.A#f(II)I:0" ["_root_.A#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:_root_.A#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:_root_.A#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:_root_.A#f(II)I:0") "_root_.A#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "_root_.A#f(II)I") (achates_tv_active% "active:_root_.A#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_root_.A#f(II)I:0") (achates_tv_active% "active:_root_.A#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_root_.A#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "_root_.A#f(II)I" (achates_tv_active% "active:_root_.A#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "_root_.A#f(II)I" (achates_tv_active% "active:_root_.A#f(II)I:0")

achates_tv_reads _root_.Ir.doc "_root_.A#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "_root_.A#f(II)I"

achates_tv_route_record _root_.Ir.doc "_root_.A#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_root_.A#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_root_.A#f(II)I:0") "_root_.A#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_root_.A#f(II)I:0") (achates_tv_active% "active:_root_.A#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:_root_.A#f(II)I:0") "_root_.A#f(II)I"

achates_tv_words _root_.Ir.doc "_root_.A#f(II)I"

achates_tv_activation_root _root_.Ir.doc "\x61xiom.\x69mplemented_by#f(I)I"

achates_tv_active_leaf "active:\x61xiom.\x69mplemented_by#f(I)I:0" ["\x61xiom.\x69mplemented_by#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0") "\x61xiom.\x69mplemented_by#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "\x61xiom.\x69mplemented_by#f(I)I") (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0") (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "\x61xiom.\x69mplemented_by#f(I)I" (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "\x61xiom.\x69mplemented_by#f(I)I" (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0")

achates_tv_reads _root_.Ir.doc "\x61xiom.\x69mplemented_by#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "\x61xiom.\x69mplemented_by#f(I)I"

achates_tv_route_record _root_.Ir.doc "\x61xiom.\x69mplemented_by#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0") "\x61xiom.\x69mplemented_by#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0") (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:\x61xiom.\x69mplemented_by#f(I)I:0") "\x61xiom.\x69mplemented_by#f(I)I"

achates_tv_words _root_.Ir.doc "\x61xiom.\x69mplemented_by#f(I)I"

achates_tv_activation_root _root_.Ir.doc "end.fun#f(II)I"

achates_tv_active_leaf "active:end.fun#f(II)I:0" ["end.fun#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:end.fun#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:end.fun#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:end.fun#f(II)I:0") "end.fun#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "end.fun#f(II)I") (achates_tv_active% "active:end.fun#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:end.fun#f(II)I:0") (achates_tv_active% "active:end.fun#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:end.fun#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "end.fun#f(II)I" (achates_tv_active% "active:end.fun#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "end.fun#f(II)I" (achates_tv_active% "active:end.fun#f(II)I:0")

achates_tv_reads _root_.Ir.doc "end.fun#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "end.fun#f(II)I"

achates_tv_route_record _root_.Ir.doc "end.fun#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:end.fun#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:end.fun#f(II)I:0") "end.fun#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:end.fun#f(II)I:0") (achates_tv_active% "active:end.fun#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:end.fun#f(II)I:0") "end.fun#f(II)I"

achates_tv_words _root_.Ir.doc "end.fun#f(II)I"

achates_tv_activation_root _root_.Ir.doc "p$q.R#f(II)I"

achates_tv_active_leaf "active:p$q.R#f(II)I:0" ["p$q.R#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:p$q.R#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:p$q.R#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:p$q.R#f(II)I:0") "p$q.R#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p$q.R#f(II)I") (achates_tv_active% "active:p$q.R#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p$q.R#f(II)I:0") (achates_tv_active% "active:p$q.R#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p$q.R#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "p$q.R#f(II)I" (achates_tv_active% "active:p$q.R#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "p$q.R#f(II)I" (achates_tv_active% "active:p$q.R#f(II)I:0")

achates_tv_reads _root_.Ir.doc "p$q.R#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "p$q.R#f(II)I"

achates_tv_route_record _root_.Ir.doc "p$q.R#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p$q.R#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p$q.R#f(II)I:0") "p$q.R#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p$q.R#f(II)I:0") (achates_tv_active% "active:p$q.R#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p$q.R#f(II)I:0") "p$q.R#f(II)I"

achates_tv_words _root_.Ir.doc "p$q.R#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Main#f(I)I"

achates_tv_active_leaf "active:spec.Main#f(I)I:0" ["spec.Main#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Main#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Main#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Main#f(I)I:0") "spec.Main#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Main#f(I)I") (achates_tv_active% "active:spec.Main#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Main#f(I)I:0") (achates_tv_active% "active:spec.Main#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Main#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Main#f(I)I" (achates_tv_active% "active:spec.Main#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Main#f(I)I" (achates_tv_active% "active:spec.Main#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Main#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Main#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Main#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Main#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Main#f(I)I:0") "spec.Main#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Main#f(I)I:0") (achates_tv_active% "active:spec.Main#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Main#f(I)I:0") "spec.Main#f(I)I"

achates_tv_words _root_.Ir.doc "spec.Main#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesPackageWords#plain(II)I"

achates_tv_active_leaf "active:spec.NamesPackageWords#plain(II)I:0" ["spec.NamesPackageWords#plain(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0") "spec.NamesPackageWords#plain(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesPackageWords#plain(II)I") (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0") (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesPackageWords#plain(II)I" (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesPackageWords#plain(II)I" (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesPackageWords#plain(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesPackageWords#plain(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesPackageWords#plain(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0") "spec.NamesPackageWords#plain(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0") (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageWords#plain(II)I:0") "spec.NamesPackageWords#plain(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesPackageWords#plain(II)I"

achates_tv_activation_root _root_.Ir.doc "\x75nsafe.\x73orry#f(II)I"

achates_tv_active_leaf "active:\x75nsafe.\x73orry#f(II)I:0" ["\x75nsafe.\x73orry#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0") "\x75nsafe.\x73orry#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "\x75nsafe.\x73orry#f(II)I") (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0") (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "\x75nsafe.\x73orry#f(II)I" (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "\x75nsafe.\x73orry#f(II)I" (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0")

achates_tv_reads _root_.Ir.doc "\x75nsafe.\x73orry#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "\x75nsafe.\x73orry#f(II)I"

achates_tv_route_record _root_.Ir.doc "\x75nsafe.\x73orry#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0") "\x75nsafe.\x73orry#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0") (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:\x75nsafe.\x73orry#f(II)I:0") "\x75nsafe.\x73orry#f(II)I"

achates_tv_words _root_.Ir.doc "\x75nsafe.\x73orry#f(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "Bridge.Entry#f(II)I" _root_.Bridge.Entry.f

achates_tv_scalar_entry _root_.Ir.doc "_.B#f(I)I" _root_.«_».B.f

achates_tv_scalar_entry _root_.Ir.doc "_hyg.A#f(II)I" _root_.«_hyg_».A.f

achates_tv_scalar_entry _root_.Ir.doc "_root_.A#f(II)I" _root_.«_root__».A.f

achates_tv_scalar_entry _root_.Ir.doc "\x61xiom.\x69mplemented_by#f(I)I" _root_.ax_iom.im_plemented_by.f

achates_tv_scalar_entry _root_.Ir.doc "end.fun#f(II)I" _root_.«end».«fun».f

achates_tv_scalar_entry _root_.Ir.doc "p$q.R#f(II)I" _root_.«p$q».R.f

achates_tv_scalar_entry _root_.Ir.doc "spec.Main#f(I)I" _root_.spec.Main.f

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesPackageWords#plain(II)I" _root_.spec.NamesPackageWords.plain

achates_tv_scalar_entry _root_.Ir.doc "\x75nsafe.\x73orry#f(II)I" _root_.un_safe.so_rry.f

-- tv-method: "Bridge.Entry#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.ior,place.local,stmt.return,type.I
-- tv-covered: yes
theorem Bridge.Entry.f.tv : _root_.Sem.tv _root_.Ir.doc "Bridge.Entry#f(II)I" _root_.Bridge.Entry.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "_.B#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem «_».B.f.tv : _root_.Sem.tv _root_.Ir.doc "_.B#f(I)I" _root_.«_».B.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "_hyg.A#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem «_hyg_».A.f.tv : _root_.Sem.tv _root_.Ir.doc "_hyg.A#f(II)I" _root_.«_hyg_».A.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "_root_.A#f(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem «_root__».A.f.tv : _root_.Sem.tv _root_.Ir.doc "_root_.A#f(II)I" _root_.«_root__».A.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "\x61xiom.\x69mplemented_by#f(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem ax_iom.im_plemented_by.f.tv : _root_.Sem.tv _root_.Ir.doc "\x61xiom.\x69mplemented_by#f(I)I" _root_.ax_iom.im_plemented_by.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "end.fun#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem «end».«fun».f.tv : _root_.Sem.tv _root_.Ir.doc "end.fun#f(II)I" _root_.«end».«fun».f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p$q.R#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.iand,place.local,stmt.return,type.I
-- tv-covered: yes
theorem «p$q».R.f.tv : _root_.Sem.tv _root_.Ir.doc "p$q.R#f(II)I" _root_.«p$q».R.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Main#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Main.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.Main#f(I)I" _root_.spec.Main.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesPackageWords#plain(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesPackageWords.plain.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesPackageWords#plain(II)I" _root_.spec.NamesPackageWords.plain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "\x75nsafe.\x73orry#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem un_safe.so_rry.f.tv : _root_.Sem.tv _root_.Ir.doc "\x75nsafe.\x73orry#f(II)I" _root_.un_safe.so_rry.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
