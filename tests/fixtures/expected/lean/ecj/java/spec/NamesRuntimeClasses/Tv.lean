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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Bool#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Bridge#respond(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Bridge#serve(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IO#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JInt#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JLong#f(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JResult#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JResult#ok(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.List#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeClasses#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.UInt32#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Unit#f(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Bool#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Bridge#respond(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Bridge#serve(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IO#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JInt#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JLong#f(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JResult#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JResult#ok(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.List#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeClasses#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.UInt32#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Unit#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Bool#f(II)I"

achates_tv_active_leaf "active:spec.Bool#f(II)I:0" ["spec.Bool#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Bool#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Bool#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Bool#f(II)I:0") "spec.Bool#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Bool#f(II)I") (achates_tv_active% "active:spec.Bool#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bool#f(II)I:0") (achates_tv_active% "active:spec.Bool#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bool#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Bool#f(II)I" (achates_tv_active% "active:spec.Bool#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Bool#f(II)I" (achates_tv_active% "active:spec.Bool#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Bool#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Bool#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Bool#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bool#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bool#f(II)I:0") "spec.Bool#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bool#f(II)I:0") (achates_tv_active% "active:spec.Bool#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bool#f(II)I:0") "spec.Bool#f(II)I"

achates_tv_words _root_.Ir.doc "spec.Bool#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Bridge#respond(II)I"

achates_tv_active_leaf "active:spec.Bridge#respond(II)I:0" ["spec.Bridge#respond(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Bridge#respond(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Bridge#respond(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Bridge#respond(II)I:0") "spec.Bridge#respond(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Bridge#respond(II)I") (achates_tv_active% "active:spec.Bridge#respond(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bridge#respond(II)I:0") (achates_tv_active% "active:spec.Bridge#respond(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bridge#respond(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Bridge#respond(II)I" (achates_tv_active% "active:spec.Bridge#respond(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Bridge#respond(II)I" (achates_tv_active% "active:spec.Bridge#respond(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Bridge#respond(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Bridge#respond(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Bridge#respond(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bridge#respond(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bridge#respond(II)I:0") "spec.Bridge#respond(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bridge#respond(II)I:0") (achates_tv_active% "active:spec.Bridge#respond(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bridge#respond(II)I:0") "spec.Bridge#respond(II)I"

achates_tv_words _root_.Ir.doc "spec.Bridge#respond(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Bridge#serve(I)I"

achates_tv_active_leaf "active:spec.Bridge#serve(I)I:0" ["spec.Bridge#serve(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Bridge#serve(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Bridge#serve(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Bridge#serve(I)I:0") "spec.Bridge#serve(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Bridge#serve(I)I") (achates_tv_active% "active:spec.Bridge#serve(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bridge#serve(I)I:0") (achates_tv_active% "active:spec.Bridge#serve(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bridge#serve(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Bridge#serve(I)I" (achates_tv_active% "active:spec.Bridge#serve(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Bridge#serve(I)I" (achates_tv_active% "active:spec.Bridge#serve(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Bridge#serve(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Bridge#serve(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Bridge#serve(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bridge#serve(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bridge#serve(I)I:0") "spec.Bridge#serve(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bridge#serve(I)I:0") (achates_tv_active% "active:spec.Bridge#serve(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Bridge#serve(I)I:0") "spec.Bridge#serve(I)I"

achates_tv_words _root_.Ir.doc "spec.Bridge#serve(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IO#f(II)I"

achates_tv_active_leaf "active:spec.IO#f(II)I:0" ["spec.IO#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IO#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IO#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IO#f(II)I:0") "spec.IO#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IO#f(II)I") (achates_tv_active% "active:spec.IO#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IO#f(II)I:0") (achates_tv_active% "active:spec.IO#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IO#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IO#f(II)I" (achates_tv_active% "active:spec.IO#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IO#f(II)I" (achates_tv_active% "active:spec.IO#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IO#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IO#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IO#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IO#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IO#f(II)I:0") "spec.IO#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IO#f(II)I:0") (achates_tv_active% "active:spec.IO#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IO#f(II)I:0") "spec.IO#f(II)I"

achates_tv_words _root_.Ir.doc "spec.IO#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JInt#f(I)I"

achates_tv_active_leaf "active:spec.JInt#f(I)I:0" ["spec.JInt#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JInt#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.JInt#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JInt#f(I)I:0") "spec.JInt#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JInt#f(I)I") (achates_tv_active% "active:spec.JInt#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JInt#f(I)I:0") (achates_tv_active% "active:spec.JInt#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JInt#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JInt#f(I)I" (achates_tv_active% "active:spec.JInt#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JInt#f(I)I" (achates_tv_active% "active:spec.JInt#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JInt#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JInt#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JInt#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JInt#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JInt#f(I)I:0") "spec.JInt#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JInt#f(I)I:0") (achates_tv_active% "active:spec.JInt#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JInt#f(I)I:0") "spec.JInt#f(I)I"

achates_tv_words _root_.Ir.doc "spec.JInt#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JLong#f(J)J"

achates_tv_active_leaf "active:spec.JLong#f(J)J:0" ["spec.JLong#f(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JLong#f(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.JLong#f(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JLong#f(J)J:0") "spec.JLong#f(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JLong#f(J)J") (achates_tv_active% "active:spec.JLong#f(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JLong#f(J)J:0") (achates_tv_active% "active:spec.JLong#f(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JLong#f(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JLong#f(J)J" (achates_tv_active% "active:spec.JLong#f(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JLong#f(J)J" (achates_tv_active% "active:spec.JLong#f(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JLong#f(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JLong#f(J)J"

achates_tv_route_record _root_.Ir.doc "spec.JLong#f(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JLong#f(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JLong#f(J)J:0") "spec.JLong#f(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JLong#f(J)J:0") (achates_tv_active% "active:spec.JLong#f(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JLong#f(J)J:0") "spec.JLong#f(J)J"

achates_tv_words _root_.Ir.doc "spec.JLong#f(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JResult#f(II)I"

achates_tv_active_leaf "active:spec.JResult#f(II)I:0" ["spec.JResult#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JResult#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.JResult#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JResult#f(II)I:0") "spec.JResult#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JResult#f(II)I") (achates_tv_active% "active:spec.JResult#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JResult#f(II)I:0") (achates_tv_active% "active:spec.JResult#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JResult#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JResult#f(II)I" (achates_tv_active% "active:spec.JResult#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JResult#f(II)I" (achates_tv_active% "active:spec.JResult#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JResult#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JResult#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JResult#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JResult#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JResult#f(II)I:0") "spec.JResult#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JResult#f(II)I:0") (achates_tv_active% "active:spec.JResult#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JResult#f(II)I:0") "spec.JResult#f(II)I"

achates_tv_words _root_.Ir.doc "spec.JResult#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JResult#ok(I)I"

achates_tv_active_leaf "active:spec.JResult#ok(I)I:0" ["spec.JResult#ok(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JResult#ok(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.JResult#ok(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JResult#ok(I)I:0") "spec.JResult#ok(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JResult#ok(I)I") (achates_tv_active% "active:spec.JResult#ok(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JResult#ok(I)I:0") (achates_tv_active% "active:spec.JResult#ok(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JResult#ok(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JResult#ok(I)I" (achates_tv_active% "active:spec.JResult#ok(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JResult#ok(I)I" (achates_tv_active% "active:spec.JResult#ok(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JResult#ok(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JResult#ok(I)I"

achates_tv_route_record _root_.Ir.doc "spec.JResult#ok(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JResult#ok(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JResult#ok(I)I:0") "spec.JResult#ok(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JResult#ok(I)I:0") (achates_tv_active% "active:spec.JResult#ok(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JResult#ok(I)I:0") "spec.JResult#ok(I)I"

achates_tv_words _root_.Ir.doc "spec.JResult#ok(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.List#f(I)I"

achates_tv_active_leaf "active:spec.List#f(I)I:0" ["spec.List#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.List#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.List#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.List#f(I)I:0") "spec.List#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.List#f(I)I") (achates_tv_active% "active:spec.List#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.List#f(I)I:0") (achates_tv_active% "active:spec.List#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.List#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.List#f(I)I" (achates_tv_active% "active:spec.List#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.List#f(I)I" (achates_tv_active% "active:spec.List#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.List#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.List#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.List#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.List#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.List#f(I)I:0") "spec.List#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.List#f(I)I:0") (achates_tv_active% "active:spec.List#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.List#f(I)I:0") "spec.List#f(I)I"

achates_tv_words _root_.Ir.doc "spec.List#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeClasses#div(II)I"

achates_tv_active_leaf "active:spec.NamesRuntimeClasses#div(II)I:0" ["spec.NamesRuntimeClasses#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0") "spec.NamesRuntimeClasses#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeClasses#div(II)I") (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeClasses#div(II)I" (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeClasses#div(II)I" (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeClasses#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeClasses#div(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeClasses#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0") "spec.NamesRuntimeClasses#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeClasses#div(II)I:0") "spec.NamesRuntimeClasses#div(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeClasses#div(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.UInt32#f(I)I"

achates_tv_active_leaf "active:spec.UInt32#f(I)I:0" ["spec.UInt32#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.UInt32#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.UInt32#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.UInt32#f(I)I:0") "spec.UInt32#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.UInt32#f(I)I") (achates_tv_active% "active:spec.UInt32#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UInt32#f(I)I:0") (achates_tv_active% "active:spec.UInt32#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UInt32#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.UInt32#f(I)I" (achates_tv_active% "active:spec.UInt32#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.UInt32#f(I)I" (achates_tv_active% "active:spec.UInt32#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.UInt32#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.UInt32#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.UInt32#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UInt32#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UInt32#f(I)I:0") "spec.UInt32#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UInt32#f(I)I:0") (achates_tv_active% "active:spec.UInt32#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.UInt32#f(I)I:0") "spec.UInt32#f(I)I"

achates_tv_words _root_.Ir.doc "spec.UInt32#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Unit#f(I)I"

achates_tv_active_leaf "active:spec.Unit#f(I)I:0" ["spec.Unit#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Unit#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Unit#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Unit#f(I)I:0") "spec.Unit#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Unit#f(I)I") (achates_tv_active% "active:spec.Unit#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Unit#f(I)I:0") (achates_tv_active% "active:spec.Unit#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Unit#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Unit#f(I)I" (achates_tv_active% "active:spec.Unit#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Unit#f(I)I" (achates_tv_active% "active:spec.Unit#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Unit#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Unit#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Unit#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Unit#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Unit#f(I)I:0") "spec.Unit#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Unit#f(I)I:0") (achates_tv_active% "active:spec.Unit#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Unit#f(I)I:0") "spec.Unit#f(I)I"

achates_tv_words _root_.Ir.doc "spec.Unit#f(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Bool#f(II)I" _root_.spec.Bool.f

achates_tv_scalar_entry _root_.Ir.doc "spec.Bridge#respond(II)I" _root_.spec.Bridge.respond

achates_tv_scalar_entry _root_.Ir.doc "spec.Bridge#serve(I)I" _root_.spec.Bridge.serve

achates_tv_scalar_entry _root_.Ir.doc "spec.IO#f(II)I" _root_.spec.IO.f

achates_tv_scalar_entry _root_.Ir.doc "spec.JInt#f(I)I" _root_.spec.JInt.f

achates_tv_scalar_entry _root_.Ir.doc "spec.JLong#f(J)J" _root_.spec.JLong.f

achates_tv_scalar_entry _root_.Ir.doc "spec.JResult#f(II)I" _root_.spec.JResult.f

achates_tv_scalar_entry _root_.Ir.doc "spec.JResult#ok(I)I" _root_.spec.JResult.ok

achates_tv_scalar_entry _root_.Ir.doc "spec.List#f(I)I" _root_.spec.List.f

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeClasses#div(II)I" _root_.spec.NamesRuntimeClasses.div

achates_tv_scalar_entry _root_.Ir.doc "spec.UInt32#f(I)I" _root_.spec.UInt32.f

achates_tv_scalar_entry _root_.Ir.doc "spec.Unit#f(I)I" _root_.spec.Unit.f

-- tv-method: "spec.Bool#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Bool.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.Bool#f(II)I" _root_.spec.Bool.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Bridge#respond(II)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Bridge.respond.tv : _root_.Sem.tv _root_.Ir.doc "spec.Bridge#respond(II)I" _root_.spec.Bridge.respond [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Bridge#serve(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Bridge.serve.tv : _root_.Sem.tv _root_.Ir.doc "spec.Bridge#serve(I)I" _root_.spec.Bridge.serve [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IO#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IO.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.IO#f(II)I" _root_.spec.IO.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.JInt#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.JInt.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.JInt#f(I)I" _root_.spec.JInt.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.JLong#f(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.JLong.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.JLong#f(J)J" _root_.spec.JLong.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.JResult#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.JResult.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.JResult#f(II)I" _root_.spec.JResult.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.JResult#ok(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.JResult.ok.tv : _root_.Sem.tv _root_.Ir.doc "spec.JResult#ok(I)I" _root_.spec.JResult.ok [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.List#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.List.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.List#f(I)I" _root_.spec.List.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeClasses#div(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRuntimeClasses.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeClasses#div(II)I" _root_.spec.NamesRuntimeClasses.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.UInt32#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.UInt32.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.UInt32#f(I)I" _root_.spec.UInt32.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Unit#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Unit.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.Unit#f(I)I" _root_.spec.Unit.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
