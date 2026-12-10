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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowFreshKt#afterWrite([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowFreshKt#always(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowFreshKt#alwaysArray(I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowFreshKt#alwaysInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowFreshKt#alwaysLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowFreshKt#notThrown(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ThrowFreshKt#viaCall(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowFreshKt#afterWrite([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowFreshKt#always(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowFreshKt#alwaysArray(I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowFreshKt#alwaysInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowFreshKt#alwaysLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowFreshKt#notThrown(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowFreshKt#viaCall(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowFreshKt#afterWrite([I)V"

achates_tv_active_leaf "active:spec.ThrowFreshKt#afterWrite([I)V:0" ["spec.ThrowFreshKt#afterWrite([I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0") "spec.ThrowFreshKt#afterWrite([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowFreshKt#afterWrite([I)V") (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0") (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowFreshKt#afterWrite([I)V" (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowFreshKt#afterWrite([I)V" (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowFreshKt#afterWrite([I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowFreshKt#afterWrite([I)V"

achates_tv_route_record _root_.Ir.doc "spec.ThrowFreshKt#afterWrite([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0") "spec.ThrowFreshKt#afterWrite([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0") (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#afterWrite([I)V:0") "spec.ThrowFreshKt#afterWrite([I)V"

achates_tv_words _root_.Ir.doc "spec.ThrowFreshKt#afterWrite([I)V"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowFreshKt#always(I)V"

achates_tv_active_leaf "active:spec.ThrowFreshKt#always(I)V:0" ["spec.ThrowFreshKt#always(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0") "spec.ThrowFreshKt#always(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowFreshKt#always(I)V") (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0") (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowFreshKt#always(I)V" (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowFreshKt#always(I)V" (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowFreshKt#always(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowFreshKt#always(I)V"

achates_tv_route_record _root_.Ir.doc "spec.ThrowFreshKt#always(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0") "spec.ThrowFreshKt#always(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0") (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#always(I)V:0") "spec.ThrowFreshKt#always(I)V"

achates_tv_words _root_.Ir.doc "spec.ThrowFreshKt#always(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowFreshKt#alwaysArray(I)[I"

achates_tv_active_leaf "active:spec.ThrowFreshKt#alwaysArray(I)[I:0" ["spec.ThrowFreshKt#alwaysArray(I)[I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0") "spec.ThrowFreshKt#alwaysArray(I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowFreshKt#alwaysArray(I)[I") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowFreshKt#alwaysArray(I)[I" (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowFreshKt#alwaysArray(I)[I" (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowFreshKt#alwaysArray(I)[I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowFreshKt#alwaysArray(I)[I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowFreshKt#alwaysArray(I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0") "spec.ThrowFreshKt#alwaysArray(I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysArray(I)[I:0") "spec.ThrowFreshKt#alwaysArray(I)[I"

achates_tv_words _root_.Ir.doc "spec.ThrowFreshKt#alwaysArray(I)[I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowFreshKt#alwaysInt(I)I"

achates_tv_active_leaf "active:spec.ThrowFreshKt#alwaysInt(I)I:0" ["spec.ThrowFreshKt#alwaysInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0") "spec.ThrowFreshKt#alwaysInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowFreshKt#alwaysInt(I)I") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowFreshKt#alwaysInt(I)I" (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowFreshKt#alwaysInt(I)I" (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowFreshKt#alwaysInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowFreshKt#alwaysInt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowFreshKt#alwaysInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0") "spec.ThrowFreshKt#alwaysInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysInt(I)I:0") "spec.ThrowFreshKt#alwaysInt(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowFreshKt#alwaysInt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowFreshKt#alwaysLong(J)J"

achates_tv_active_leaf "active:spec.ThrowFreshKt#alwaysLong(J)J:0" ["spec.ThrowFreshKt#alwaysLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0") "spec.ThrowFreshKt#alwaysLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowFreshKt#alwaysLong(J)J") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowFreshKt#alwaysLong(J)J" (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowFreshKt#alwaysLong(J)J" (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowFreshKt#alwaysLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowFreshKt#alwaysLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.ThrowFreshKt#alwaysLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0") "spec.ThrowFreshKt#alwaysLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#alwaysLong(J)J:0") "spec.ThrowFreshKt#alwaysLong(J)J"

achates_tv_words _root_.Ir.doc "spec.ThrowFreshKt#alwaysLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowFreshKt#notThrown(I)I"

achates_tv_active_leaf "active:spec.ThrowFreshKt#notThrown(I)I:0" ["spec.ThrowFreshKt#notThrown(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0") "spec.ThrowFreshKt#notThrown(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowFreshKt#notThrown(I)I") (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0") (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowFreshKt#notThrown(I)I" (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowFreshKt#notThrown(I)I" (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowFreshKt#notThrown(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowFreshKt#notThrown(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowFreshKt#notThrown(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0") "spec.ThrowFreshKt#notThrown(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0") (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#notThrown(I)I:0") "spec.ThrowFreshKt#notThrown(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowFreshKt#notThrown(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ThrowFreshKt#viaCall(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.ThrowFreshKt#viaCall(I)I" "spec.ThrowFreshKt#always(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.ThrowFreshKt#viaCall(I)I" "spec.ThrowFreshKt#viaCall(I)I" "spec.ThrowFreshKt#always(I)V"

achates_tv_active_leaf "active:spec.ThrowFreshKt#viaCall(I)I:0" ["spec.ThrowFreshKt#always(I)V", "spec.ThrowFreshKt#viaCall(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0") "spec.ThrowFreshKt#always(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0") "spec.ThrowFreshKt#viaCall(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowFreshKt#always(I)V") (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ThrowFreshKt#viaCall(I)I") (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0") (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ThrowFreshKt#viaCall(I)I" (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ThrowFreshKt#viaCall(I)I" (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ThrowFreshKt#viaCall(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ThrowFreshKt#viaCall(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ThrowFreshKt#viaCall(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0") "spec.ThrowFreshKt#always(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0") "spec.ThrowFreshKt#viaCall(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0") (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ThrowFreshKt#viaCall(I)I:0") "spec.ThrowFreshKt#viaCall(I)I"

achates_tv_words _root_.Ir.doc "spec.ThrowFreshKt#viaCall(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.ArithmeticException"

achates_tv_class_position _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_chain _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_last _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_tree_root _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_class_fields _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalArgumentException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.IllegalStateException"

achates_tv_class_position _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_chain _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_last _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_tree_root _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_class_fields _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.UnsupportedOperationException"

achates_tv_class_position _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_chain _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_subclass_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_node_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_last _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_tree_root _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_fields _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.ArithmeticException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.ArithmeticException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IllegalArgumentException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IllegalArgumentException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.IllegalStateException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.IllegalStateException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "java.lang.UnsupportedOperationException"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "java.lang.UnsupportedOperationException"

achates_tv_value_fields _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_value_fields _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_value_fields _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_value_fields _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_exception _root_.Ir.doc "java.lang.ArithmeticException"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalArgumentException"

achates_tv_exception _root_.Ir.doc "java.lang.IllegalStateException"

achates_tv_exception _root_.Ir.doc "java.lang.UnsupportedOperationException"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowFreshKt#afterWrite([I)V" _root_.spec.ThrowFreshKt.afterWrite

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowFreshKt#always(I)V" _root_.spec.ThrowFreshKt.always

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowFreshKt#alwaysArray(I)[I" _root_.spec.ThrowFreshKt.alwaysArray

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowFreshKt#alwaysInt(I)I" _root_.spec.ThrowFreshKt.alwaysInt

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowFreshKt#alwaysLong(J)J" _root_.spec.ThrowFreshKt.alwaysLong

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowFreshKt#notThrown(I)I" _root_.spec.ThrowFreshKt.notThrown

achates_tv_scalar_entry _root_.Ir.doc "spec.ThrowFreshKt#viaCall(I)I" _root_.spec.ThrowFreshKt.viaCall

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowFreshKt#afterWrite([I)V" _root_.spec.ThrowFreshKt.afterWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowFreshKt#afterWrite([I)V" _root_.spec.ThrowFreshKt.afterWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ThrowFreshKt#afterWrite([I)V"
-- tv-kinds: expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.store,stmt.throw,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ThrowFreshKt.afterWrite.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowFreshKt#afterWrite([I)V" _root_.spec.ThrowFreshKt.afterWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowFreshKt#always(I)V"
-- tv-kinds: stmt.throw,type.I,type.V
-- tv-covered: yes
theorem spec.ThrowFreshKt.always.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowFreshKt#always(I)V" _root_.spec.ThrowFreshKt.always [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowFreshKt#alwaysArray(I)[I" _root_.spec.ThrowFreshKt.alwaysArray _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ThrowFreshKt#alwaysArray(I)[I" _root_.spec.ThrowFreshKt.alwaysArray _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ThrowFreshKt#alwaysArray(I)[I"
-- tv-kinds: stmt.throw,type.I,type.arr
-- tv-covered: yes
theorem spec.ThrowFreshKt.alwaysArray.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowFreshKt#alwaysArray(I)[I" _root_.spec.ThrowFreshKt.alwaysArray [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowFreshKt#alwaysInt(I)I"
-- tv-kinds: stmt.throw,type.I
-- tv-covered: yes
theorem spec.ThrowFreshKt.alwaysInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowFreshKt#alwaysInt(I)I" _root_.spec.ThrowFreshKt.alwaysInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowFreshKt#alwaysLong(J)J"
-- tv-kinds: stmt.throw,type.J
-- tv-covered: yes
theorem spec.ThrowFreshKt.alwaysLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowFreshKt#alwaysLong(J)J" _root_.spec.ThrowFreshKt.alwaysLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowFreshKt#notThrown(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ThrowFreshKt.notThrown.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowFreshKt#notThrown(I)I" _root_.spec.ThrowFreshKt.notThrown [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ThrowFreshKt#viaCall(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.call,stmt.return,type.I
-- tv-covered: yes
theorem spec.ThrowFreshKt.viaCall.tv : _root_.Sem.tv _root_.Ir.doc "spec.ThrowFreshKt#viaCall(I)I" _root_.spec.ThrowFreshKt.viaCall [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
