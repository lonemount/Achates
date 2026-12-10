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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadKeyword#end(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadKeyword#end(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadKeyword#fun(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadKeyword#fun(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadKeyword#match(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadKeyword#\x73orry(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadKeyword#\x73orry(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadKeyword#\x75nsafe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadKeyword#\x75nsafe(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadKeyword#end(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadKeyword#end(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadKeyword#fun(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadKeyword#fun(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadKeyword#match(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadKeyword#\x73orry(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadKeyword#\x73orry(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadKeyword#\x75nsafe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadKeyword#\x75nsafe(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadKeyword#end(I)I"

achates_tv_active_leaf "active:spec.NamesOverloadKeyword#end(I)I:0" ["spec.NamesOverloadKeyword#end(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0") "spec.NamesOverloadKeyword#end(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadKeyword#end(I)I") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadKeyword#end(I)I" (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadKeyword#end(I)I" (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadKeyword#end(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadKeyword#end(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadKeyword#end(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0") "spec.NamesOverloadKeyword#end(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(I)I:0") "spec.NamesOverloadKeyword#end(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadKeyword#end(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadKeyword#end(J)J"

achates_tv_active_leaf "active:spec.NamesOverloadKeyword#end(J)J:0" ["spec.NamesOverloadKeyword#end(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0") "spec.NamesOverloadKeyword#end(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadKeyword#end(J)J") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadKeyword#end(J)J" (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadKeyword#end(J)J" (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadKeyword#end(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadKeyword#end(J)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadKeyword#end(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0") "spec.NamesOverloadKeyword#end(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#end(J)J:0") "spec.NamesOverloadKeyword#end(J)J"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadKeyword#end(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadKeyword#fun(I)I"

achates_tv_active_leaf "active:spec.NamesOverloadKeyword#fun(I)I:0" ["spec.NamesOverloadKeyword#fun(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0") "spec.NamesOverloadKeyword#fun(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadKeyword#fun(I)I") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadKeyword#fun(I)I" (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadKeyword#fun(I)I" (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadKeyword#fun(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadKeyword#fun(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadKeyword#fun(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0") "spec.NamesOverloadKeyword#fun(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(I)I:0") "spec.NamesOverloadKeyword#fun(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadKeyword#fun(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadKeyword#fun(JI)J"

achates_tv_active_leaf "active:spec.NamesOverloadKeyword#fun(JI)J:0" ["spec.NamesOverloadKeyword#fun(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0") "spec.NamesOverloadKeyword#fun(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadKeyword#fun(JI)J") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadKeyword#fun(JI)J" (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadKeyword#fun(JI)J" (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadKeyword#fun(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadKeyword#fun(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadKeyword#fun(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0") "spec.NamesOverloadKeyword#fun(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#fun(JI)J:0") "spec.NamesOverloadKeyword#fun(JI)J"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadKeyword#fun(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadKeyword#match(I)I"

achates_tv_active_leaf "active:spec.NamesOverloadKeyword#match(I)I:0" ["spec.NamesOverloadKeyword#match(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0") "spec.NamesOverloadKeyword#match(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadKeyword#match(I)I") (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadKeyword#match(I)I" (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadKeyword#match(I)I" (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadKeyword#match(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadKeyword#match(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadKeyword#match(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0") "spec.NamesOverloadKeyword#match(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#match(I)I:0") "spec.NamesOverloadKeyword#match(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadKeyword#match(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(I)I"

achates_tv_active_leaf "active:spec.NamesOverloadKeyword#\x73orry(I)I:0" ["spec.NamesOverloadKeyword#\x73orry(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0") "spec.NamesOverloadKeyword#\x73orry(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(I)I") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(I)I" (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(I)I" (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0") "spec.NamesOverloadKeyword#\x73orry(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(I)I:0") "spec.NamesOverloadKeyword#\x73orry(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(JI)J"

achates_tv_active_leaf "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0" ["spec.NamesOverloadKeyword#\x73orry(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0") "spec.NamesOverloadKeyword#\x73orry(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(JI)J") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(JI)J" (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(JI)J" (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0") "spec.NamesOverloadKeyword#\x73orry(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x73orry(JI)J:0") "spec.NamesOverloadKeyword#\x73orry(JI)J"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(I)I"

achates_tv_active_leaf "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0" ["spec.NamesOverloadKeyword#\x75nsafe(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0") "spec.NamesOverloadKeyword#\x75nsafe(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(I)I") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(I)I" (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(I)I" (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0") "spec.NamesOverloadKeyword#\x75nsafe(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(I)I:0") "spec.NamesOverloadKeyword#\x75nsafe(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(J)J"

achates_tv_active_leaf "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0" ["spec.NamesOverloadKeyword#\x75nsafe(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0") "spec.NamesOverloadKeyword#\x75nsafe(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(J)J") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(J)J" (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(J)J" (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(J)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0") "spec.NamesOverloadKeyword#\x75nsafe(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadKeyword#\x75nsafe(J)J:0") "spec.NamesOverloadKeyword#\x75nsafe(J)J"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadKeyword#end(I)I" _root_.spec.NamesOverloadKeyword.end_I_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadKeyword#end(J)J" _root_.spec.NamesOverloadKeyword.end_J_J

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadKeyword#fun(I)I" _root_.spec.NamesOverloadKeyword.fun_I_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadKeyword#fun(JI)J" _root_.spec.NamesOverloadKeyword.fun_JI_J

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadKeyword#match(I)I" _root_.spec.NamesOverloadKeyword.«match»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(I)I" _root_.spec.NamesOverloadKeyword.so_rry_I_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(JI)J" _root_.spec.NamesOverloadKeyword.so_rry_JI_J

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(I)I" _root_.spec.NamesOverloadKeyword.un_safe_I_I

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(J)J" _root_.spec.NamesOverloadKeyword.un_safe_J_J

-- tv-method: "spec.NamesOverloadKeyword#end(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadKeyword.end_I_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadKeyword#end(I)I" _root_.spec.NamesOverloadKeyword.end_I_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadKeyword#end(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesOverloadKeyword.end_J_J.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadKeyword#end(J)J" _root_.spec.NamesOverloadKeyword.end_J_J [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadKeyword#fun(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadKeyword.fun_I_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadKeyword#fun(I)I" _root_.spec.NamesOverloadKeyword.fun_I_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadKeyword#fun(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lmul,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.NamesOverloadKeyword.fun_JI_J.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadKeyword#fun(JI)J" _root_.spec.NamesOverloadKeyword.fun_JI_J [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadKeyword#match(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadKeyword.«match».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadKeyword#match(I)I" _root_.spec.NamesOverloadKeyword.«match» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadKeyword#\x73orry(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadKeyword.so_rry_I_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(I)I" _root_.spec.NamesOverloadKeyword.so_rry_I_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadKeyword#\x73orry(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lxor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.NamesOverloadKeyword.so_rry_JI_J.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadKeyword#\x73orry(JI)J" _root_.spec.NamesOverloadKeyword.so_rry_JI_J [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadKeyword#\x75nsafe(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesOverloadKeyword.un_safe_I_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(I)I" _root_.spec.NamesOverloadKeyword.un_safe_I_I [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesOverloadKeyword#\x75nsafe(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesOverloadKeyword.un_safe_J_J.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadKeyword#\x75nsafe(J)J" _root_.spec.NamesOverloadKeyword.un_safe_J_J [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
