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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturn#constFalse()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturn#constTrue()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturn#id(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturn#ignoreBool(ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturn#ignoreBoolL(JZ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturn#overwrite(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturn#pick(IZJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturn#second(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturn#viaLocal(Z)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturn#constFalse()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturn#constTrue()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturn#id(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturn#ignoreBool(ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturn#ignoreBoolL(JZ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturn#overwrite(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturn#pick(IZJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturn#second(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturn#viaLocal(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturn#constFalse()Z"

achates_tv_active_leaf "active:spec.BoolParamReturn#constFalse()Z:0" ["spec.BoolParamReturn#constFalse()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0") "spec.BoolParamReturn#constFalse()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturn#constFalse()Z") (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0") (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturn#constFalse()Z" (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturn#constFalse()Z" (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturn#constFalse()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturn#constFalse()Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturn#constFalse()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0") "spec.BoolParamReturn#constFalse()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0") (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#constFalse()Z:0") "spec.BoolParamReturn#constFalse()Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturn#constFalse()Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturn#constTrue()Z"

achates_tv_active_leaf "active:spec.BoolParamReturn#constTrue()Z:0" ["spec.BoolParamReturn#constTrue()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0") "spec.BoolParamReturn#constTrue()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturn#constTrue()Z") (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0") (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturn#constTrue()Z" (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturn#constTrue()Z" (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturn#constTrue()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturn#constTrue()Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturn#constTrue()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0") "spec.BoolParamReturn#constTrue()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0") (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#constTrue()Z:0") "spec.BoolParamReturn#constTrue()Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturn#constTrue()Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturn#id(Z)Z"

achates_tv_active_leaf "active:spec.BoolParamReturn#id(Z)Z:0" ["spec.BoolParamReturn#id(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0") "spec.BoolParamReturn#id(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturn#id(Z)Z") (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0") (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturn#id(Z)Z" (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturn#id(Z)Z" (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturn#id(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturn#id(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturn#id(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0") "spec.BoolParamReturn#id(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0") (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#id(Z)Z:0") "spec.BoolParamReturn#id(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturn#id(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturn#ignoreBool(ZI)I"

achates_tv_active_leaf "active:spec.BoolParamReturn#ignoreBool(ZI)I:0" ["spec.BoolParamReturn#ignoreBool(ZI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0") "spec.BoolParamReturn#ignoreBool(ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturn#ignoreBool(ZI)I") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturn#ignoreBool(ZI)I" (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturn#ignoreBool(ZI)I" (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturn#ignoreBool(ZI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturn#ignoreBool(ZI)I"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturn#ignoreBool(ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0") "spec.BoolParamReturn#ignoreBool(ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBool(ZI)I:0") "spec.BoolParamReturn#ignoreBool(ZI)I"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturn#ignoreBool(ZI)I"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturn#ignoreBoolL(JZ)J"

achates_tv_active_leaf "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0" ["spec.BoolParamReturn#ignoreBoolL(JZ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0") "spec.BoolParamReturn#ignoreBoolL(JZ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturn#ignoreBoolL(JZ)J") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturn#ignoreBoolL(JZ)J" (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturn#ignoreBoolL(JZ)J" (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturn#ignoreBoolL(JZ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturn#ignoreBoolL(JZ)J"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturn#ignoreBoolL(JZ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0") "spec.BoolParamReturn#ignoreBoolL(JZ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#ignoreBoolL(JZ)J:0") "spec.BoolParamReturn#ignoreBoolL(JZ)J"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturn#ignoreBoolL(JZ)J"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturn#overwrite(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolParamReturn#overwrite(ZZ)Z:0" ["spec.BoolParamReturn#overwrite(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0") "spec.BoolParamReturn#overwrite(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturn#overwrite(ZZ)Z") (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0") (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturn#overwrite(ZZ)Z" (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturn#overwrite(ZZ)Z" (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturn#overwrite(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturn#overwrite(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturn#overwrite(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0") "spec.BoolParamReturn#overwrite(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0") (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#overwrite(ZZ)Z:0") "spec.BoolParamReturn#overwrite(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturn#overwrite(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturn#pick(IZJ)Z"

achates_tv_active_leaf "active:spec.BoolParamReturn#pick(IZJ)Z:0" ["spec.BoolParamReturn#pick(IZJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0") "spec.BoolParamReturn#pick(IZJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturn#pick(IZJ)Z") (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0") (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturn#pick(IZJ)Z" (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturn#pick(IZJ)Z" (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturn#pick(IZJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturn#pick(IZJ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturn#pick(IZJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0") "spec.BoolParamReturn#pick(IZJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0") (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#pick(IZJ)Z:0") "spec.BoolParamReturn#pick(IZJ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturn#pick(IZJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturn#second(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolParamReturn#second(ZZ)Z:0" ["spec.BoolParamReturn#second(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0") "spec.BoolParamReturn#second(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturn#second(ZZ)Z") (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0") (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturn#second(ZZ)Z" (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturn#second(ZZ)Z" (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturn#second(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturn#second(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturn#second(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0") "spec.BoolParamReturn#second(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0") (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#second(ZZ)Z:0") "spec.BoolParamReturn#second(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturn#second(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturn#viaLocal(Z)Z"

achates_tv_active_leaf "active:spec.BoolParamReturn#viaLocal(Z)Z:0" ["spec.BoolParamReturn#viaLocal(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0") "spec.BoolParamReturn#viaLocal(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturn#viaLocal(Z)Z") (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0") (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturn#viaLocal(Z)Z" (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturn#viaLocal(Z)Z" (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturn#viaLocal(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturn#viaLocal(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturn#viaLocal(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0") "spec.BoolParamReturn#viaLocal(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0") (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturn#viaLocal(Z)Z:0") "spec.BoolParamReturn#viaLocal(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturn#viaLocal(Z)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturn#constFalse()Z" _root_.spec.BoolParamReturn.constFalse

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturn#constTrue()Z" _root_.spec.BoolParamReturn.constTrue

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturn#id(Z)Z" _root_.spec.BoolParamReturn.id

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturn#ignoreBool(ZI)I" _root_.spec.BoolParamReturn.ignoreBool

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturn#ignoreBoolL(JZ)J" _root_.spec.BoolParamReturn.ignoreBoolL

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturn#overwrite(ZZ)Z" _root_.spec.BoolParamReturn.overwrite

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturn#pick(IZJ)Z" _root_.spec.BoolParamReturn.pick

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturn#second(ZZ)Z" _root_.spec.BoolParamReturn.second

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturn#viaLocal(Z)Z" _root_.spec.BoolParamReturn.viaLocal

-- tv-method: "spec.BoolParamReturn#constFalse()Z"
-- tv-kinds: expr.const,expr.conv,op.toBool,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturn.constFalse.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturn#constFalse()Z" _root_.spec.BoolParamReturn.constFalse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturn#constTrue()Z"
-- tv-kinds: expr.const,expr.conv,op.toBool,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturn.constTrue.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturn#constTrue()Z" _root_.spec.BoolParamReturn.constTrue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturn#id(Z)Z"
-- tv-kinds: expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturn.id.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturn#id(Z)Z" _root_.spec.BoolParamReturn.id [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturn#ignoreBool(ZI)I"
-- tv-kinds: expr.conv,expr.load,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturn.ignoreBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturn#ignoreBool(ZI)I" _root_.spec.BoolParamReturn.ignoreBool [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturn#ignoreBoolL(JZ)J"
-- tv-kinds: expr.conv,expr.load,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturn.ignoreBoolL.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturn#ignoreBoolL(JZ)J" _root_.spec.BoolParamReturn.ignoreBoolL [] [(.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturn#overwrite(ZZ)Z"
-- tv-kinds: expr.const,expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturn.overwrite.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturn#overwrite(ZZ)Z" _root_.spec.BoolParamReturn.overwrite [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturn#pick(IZJ)Z"
-- tv-kinds: expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturn.pick.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturn#pick(IZJ)Z" _root_.spec.BoolParamReturn.pick [] [(.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturn#second(ZZ)Z"
-- tv-kinds: expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturn.second.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturn#second(ZZ)Z" _root_.spec.BoolParamReturn.second [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturn#viaLocal(Z)Z"
-- tv-kinds: expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturn.viaLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturn#viaLocal(Z)Z" _root_.spec.BoolParamReturn.viaLocal [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
