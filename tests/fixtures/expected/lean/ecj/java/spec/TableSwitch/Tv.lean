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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitch#afterSwitch(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitch#dense(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitch#denseWide(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitch#grouped(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitch#holes(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitch#longSelector(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitch#offset(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitch#viaBreak(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitch#afterSwitch(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitch#dense(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitch#denseWide(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitch#grouped(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitch#holes(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitch#longSelector(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitch#offset(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitch#viaBreak(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitch#afterSwitch(I)I"

achates_tv_active_leaf "active:spec.TableSwitch#afterSwitch(I)I:0" ["spec.TableSwitch#afterSwitch(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0") "spec.TableSwitch#afterSwitch(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitch#afterSwitch(I)I") (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0") (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitch#afterSwitch(I)I" (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitch#afterSwitch(I)I" (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitch#afterSwitch(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitch#afterSwitch(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitch#afterSwitch(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0") "spec.TableSwitch#afterSwitch(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0") (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#afterSwitch(I)I:0") "spec.TableSwitch#afterSwitch(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitch#afterSwitch(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitch#dense(I)I"

achates_tv_active_leaf "active:spec.TableSwitch#dense(I)I:0" ["spec.TableSwitch#dense(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0") "spec.TableSwitch#dense(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitch#dense(I)I") (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0") (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitch#dense(I)I" (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitch#dense(I)I" (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitch#dense(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitch#dense(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitch#dense(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0") "spec.TableSwitch#dense(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0") (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#dense(I)I:0") "spec.TableSwitch#dense(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitch#dense(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitch#denseWide(I)I"

achates_tv_active_leaf "active:spec.TableSwitch#denseWide(I)I:0" ["spec.TableSwitch#denseWide(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0") "spec.TableSwitch#denseWide(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitch#denseWide(I)I") (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0") (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitch#denseWide(I)I" (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitch#denseWide(I)I" (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitch#denseWide(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitch#denseWide(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitch#denseWide(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0") "spec.TableSwitch#denseWide(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0") (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#denseWide(I)I:0") "spec.TableSwitch#denseWide(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitch#denseWide(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitch#grouped(I)I"

achates_tv_active_leaf "active:spec.TableSwitch#grouped(I)I:0" ["spec.TableSwitch#grouped(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0") "spec.TableSwitch#grouped(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitch#grouped(I)I") (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0") (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitch#grouped(I)I" (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitch#grouped(I)I" (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitch#grouped(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitch#grouped(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitch#grouped(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0") "spec.TableSwitch#grouped(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0") (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#grouped(I)I:0") "spec.TableSwitch#grouped(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitch#grouped(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitch#holes(I)I"

achates_tv_active_leaf "active:spec.TableSwitch#holes(I)I:0" ["spec.TableSwitch#holes(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0") "spec.TableSwitch#holes(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitch#holes(I)I") (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0") (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitch#holes(I)I" (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitch#holes(I)I" (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitch#holes(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitch#holes(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitch#holes(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0") "spec.TableSwitch#holes(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0") (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#holes(I)I:0") "spec.TableSwitch#holes(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitch#holes(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitch#longSelector(J)I"

achates_tv_active_leaf "active:spec.TableSwitch#longSelector(J)I:0" ["spec.TableSwitch#longSelector(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0") "spec.TableSwitch#longSelector(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitch#longSelector(J)I") (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0") (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitch#longSelector(J)I" (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitch#longSelector(J)I" (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitch#longSelector(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitch#longSelector(J)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitch#longSelector(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0") "spec.TableSwitch#longSelector(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0") (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#longSelector(J)I:0") "spec.TableSwitch#longSelector(J)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitch#longSelector(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitch#offset(I)I"

achates_tv_active_leaf "active:spec.TableSwitch#offset(I)I:0" ["spec.TableSwitch#offset(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0") "spec.TableSwitch#offset(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitch#offset(I)I") (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0") (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitch#offset(I)I" (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitch#offset(I)I" (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitch#offset(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitch#offset(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitch#offset(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0") "spec.TableSwitch#offset(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0") (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#offset(I)I:0") "spec.TableSwitch#offset(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitch#offset(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitch#viaBreak(I)I"

achates_tv_active_leaf "active:spec.TableSwitch#viaBreak(I)I:0" ["spec.TableSwitch#viaBreak(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0") "spec.TableSwitch#viaBreak(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitch#viaBreak(I)I") (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0") (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitch#viaBreak(I)I" (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitch#viaBreak(I)I" (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitch#viaBreak(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitch#viaBreak(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitch#viaBreak(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0") "spec.TableSwitch#viaBreak(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0") (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitch#viaBreak(I)I:0") "spec.TableSwitch#viaBreak(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitch#viaBreak(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitch#afterSwitch(I)I" _root_.spec.TableSwitch.afterSwitch

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitch#dense(I)I" _root_.spec.TableSwitch.dense

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitch#denseWide(I)I" _root_.spec.TableSwitch.denseWide

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitch#grouped(I)I" _root_.spec.TableSwitch.grouped

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitch#holes(I)I" _root_.spec.TableSwitch.holes

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitch#longSelector(J)I" _root_.spec.TableSwitch.longSelector

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitch#offset(I)I" _root_.spec.TableSwitch.offset

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitch#viaBreak(I)I" _root_.spec.TableSwitch.viaBreak

-- tv-method: "spec.TableSwitch#afterSwitch(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitch.afterSwitch.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitch#afterSwitch(I)I" _root_.spec.TableSwitch.afterSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitch#dense(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitch.dense.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitch#dense(I)I" _root_.spec.TableSwitch.dense [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitch#denseWide(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitch.denseWide.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitch#denseWide(I)I" _root_.spec.TableSwitch.denseWide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitch#grouped(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitch.grouped.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitch#grouped(I)I" _root_.spec.TableSwitch.grouped [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitch#holes(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitch.holes.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitch#holes(I)I" _root_.spec.TableSwitch.holes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitch#longSelector(J)I"
-- tv-kinds: expr.const,expr.conv,expr.load,op.l2i,place.local,stmt.return,stmt.switch,type.I,type.J
-- tv-covered: yes
theorem spec.TableSwitch.longSelector.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitch#longSelector(J)I" _root_.spec.TableSwitch.longSelector [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitch#offset(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitch.offset.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitch#offset(I)I" _root_.spec.TableSwitch.offset [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitch#viaBreak(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitch.viaBreak.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitch#viaBreak(I)I" _root_.spec.TableSwitch.viaBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
