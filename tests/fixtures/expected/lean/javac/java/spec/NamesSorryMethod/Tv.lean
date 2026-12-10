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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x53orryMethod#\x53ORRY(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x53orryMethod#\x53orry(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x53orryMethod#not\x53orry(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x53orryMethod#\x73orry(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x53orryMethod#\x73orry2(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x53orryMethod#\x73orryDiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x53orryMethod#\x73orryRem(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x53orryMethod#\x73orry\x53orry(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x53orryMethod#\x53ORRY(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x53orryMethod#\x53orry(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x53orryMethod#not\x53orry(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x53orryMethod#\x73orry(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x53orryMethod#\x73orry2(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x53orryMethod#\x73orryDiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x53orryMethod#\x73orryRem(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x53orryMethod#\x73orry\x53orry(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x53orryMethod#\x53ORRY(J)J"

achates_tv_active_leaf "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0" ["spec.Names\x53orryMethod#\x53ORRY(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0") "spec.Names\x53orryMethod#\x53ORRY(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x53orryMethod#\x53ORRY(J)J") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x53orryMethod#\x53ORRY(J)J" (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x53orryMethod#\x53ORRY(J)J" (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x53ORRY(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x53ORRY(J)J"

achates_tv_route_record _root_.Ir.doc "spec.Names\x53orryMethod#\x53ORRY(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0") "spec.Names\x53orryMethod#\x53ORRY(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53ORRY(J)J:0") "spec.Names\x53orryMethod#\x53ORRY(J)J"

achates_tv_words _root_.Ir.doc "spec.Names\x53orryMethod#\x53ORRY(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x53orryMethod#\x53orry(I)I"

achates_tv_active_leaf "active:spec.Names\x53orryMethod#\x53orry(I)I:0" ["spec.Names\x53orryMethod#\x53orry(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0") "spec.Names\x53orryMethod#\x53orry(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x53orryMethod#\x53orry(I)I") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x53orryMethod#\x53orry(I)I" (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x53orryMethod#\x53orry(I)I" (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x53orry(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x53orry(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x53orryMethod#\x53orry(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0") "spec.Names\x53orryMethod#\x53orry(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x53orry(I)I:0") "spec.Names\x53orryMethod#\x53orry(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x53orryMethod#\x53orry(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x53orryMethod#not\x53orry(I)I"

achates_tv_active_leaf "active:spec.Names\x53orryMethod#not\x53orry(I)I:0" ["spec.Names\x53orryMethod#not\x53orry(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0") "spec.Names\x53orryMethod#not\x53orry(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x53orryMethod#not\x53orry(I)I") (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0") (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x53orryMethod#not\x53orry(I)I" (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x53orryMethod#not\x53orry(I)I" (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x53orryMethod#not\x53orry(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x53orryMethod#not\x53orry(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x53orryMethod#not\x53orry(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0") "spec.Names\x53orryMethod#not\x53orry(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0") (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#not\x53orry(I)I:0") "spec.Names\x53orryMethod#not\x53orry(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x53orryMethod#not\x53orry(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry(I)I"

achates_tv_active_leaf "active:spec.Names\x53orryMethod#\x73orry(I)I:0" ["spec.Names\x53orryMethod#\x73orry(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0") "spec.Names\x53orryMethod#\x73orry(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry(I)I") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry(I)I" (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry(I)I" (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0") "spec.Names\x53orryMethod#\x73orry(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry(I)I:0") "spec.Names\x53orryMethod#\x73orry(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry2(I)I"

achates_tv_active_leaf "active:spec.Names\x53orryMethod#\x73orry2(I)I:0" ["spec.Names\x53orryMethod#\x73orry2(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0") "spec.Names\x53orryMethod#\x73orry2(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry2(I)I") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry2(I)I" (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry2(I)I" (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry2(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry2(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry2(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0") "spec.Names\x53orryMethod#\x73orry2(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry2(I)I:0") "spec.Names\x53orryMethod#\x73orry2(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry2(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryDiv(II)I"

achates_tv_active_leaf "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0" ["spec.Names\x53orryMethod#\x73orryDiv(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0") "spec.Names\x53orryMethod#\x73orryDiv(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryDiv(II)I") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryDiv(II)I" (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryDiv(II)I" (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryDiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryDiv(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryDiv(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0") "spec.Names\x53orryMethod#\x73orryDiv(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryDiv(II)I:0") "spec.Names\x53orryMethod#\x73orryDiv(II)I"

achates_tv_words _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryDiv(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryRem(JJ)J"

achates_tv_active_leaf "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0" ["spec.Names\x53orryMethod#\x73orryRem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0") "spec.Names\x53orryMethod#\x73orryRem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryRem(JJ)J") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryRem(JJ)J" (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryRem(JJ)J" (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryRem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryRem(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryRem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0") "spec.Names\x53orryMethod#\x73orryRem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orryRem(JJ)J:0") "spec.Names\x53orryMethod#\x73orryRem(JJ)J"

achates_tv_words _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryRem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry\x53orry(II)I"

achates_tv_active_leaf "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0" ["spec.Names\x53orryMethod#\x73orry\x53orry(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0") "spec.Names\x53orryMethod#\x73orry\x53orry(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry\x53orry(II)I") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry\x53orry(II)I" (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry\x53orry(II)I" (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry\x53orry(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry\x53orry(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry\x53orry(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0") "spec.Names\x53orryMethod#\x73orry\x53orry(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x53orryMethod#\x73orry\x53orry(II)I:0") "spec.Names\x53orryMethod#\x73orry\x53orry(II)I"

achates_tv_words _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry\x53orry(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x53orryMethod#\x53ORRY(J)J" _root_.spec.NamesSo_rryMethod.SO_RRY

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x53orryMethod#\x53orry(I)I" _root_.spec.NamesSo_rryMethod.So_rry

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x53orryMethod#not\x53orry(I)I" _root_.spec.NamesSo_rryMethod.notSo_rry

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry(I)I" _root_.spec.NamesSo_rryMethod.so_rry

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry2(I)I" _root_.spec.NamesSo_rryMethod.so_rry2

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryDiv(II)I" _root_.spec.NamesSo_rryMethod.so_rryDiv

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryRem(JJ)J" _root_.spec.NamesSo_rryMethod.so_rryRem

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry\x53orry(II)I" _root_.spec.NamesSo_rryMethod.so_rrySo_rry

-- tv-method: "spec.Names\x53orryMethod#\x53ORRY(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesSo_rryMethod.SO_RRY.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x53orryMethod#\x53ORRY(J)J" _root_.spec.NamesSo_rryMethod.SO_RRY [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x53orryMethod#\x53orry(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesSo_rryMethod.So_rry.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x53orryMethod#\x53orry(I)I" _root_.spec.NamesSo_rryMethod.So_rry [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x53orryMethod#not\x53orry(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesSo_rryMethod.notSo_rry.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x53orryMethod#not\x53orry(I)I" _root_.spec.NamesSo_rryMethod.notSo_rry [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x53orryMethod#\x73orry(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesSo_rryMethod.so_rry.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry(I)I" _root_.spec.NamesSo_rryMethod.so_rry [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x53orryMethod#\x73orry2(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishr,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesSo_rryMethod.so_rry2.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry2(I)I" _root_.spec.NamesSo_rryMethod.so_rry2 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x53orryMethod#\x73orryDiv(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesSo_rryMethod.so_rryDiv.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryDiv(II)I" _root_.spec.NamesSo_rryMethod.so_rryDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x53orryMethod#\x73orryRem(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesSo_rryMethod.so_rryRem.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x53orryMethod#\x73orryRem(JJ)J" _root_.spec.NamesSo_rryMethod.so_rryRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x53orryMethod#\x73orry\x53orry(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesSo_rryMethod.so_rrySo_rry.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x53orryMethod#\x73orry\x53orry(II)I" _root_.spec.NamesSo_rryMethod.so_rrySo_rry [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
