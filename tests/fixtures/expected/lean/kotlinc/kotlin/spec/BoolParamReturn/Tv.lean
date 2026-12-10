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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturnKt#constFalse()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturnKt#constTrue()Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturnKt#id(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturnKt#ignoreBool(ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturnKt#ignoreBoolL(JZ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturnKt#overwrite(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturnKt#pick(IZJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturnKt#second(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.BoolParamReturnKt#viaLocal(Z)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturnKt#constFalse()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturnKt#constTrue()Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturnKt#id(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturnKt#ignoreBool(ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturnKt#ignoreBoolL(JZ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturnKt#overwrite(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturnKt#pick(IZJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturnKt#second(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.BoolParamReturnKt#viaLocal(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturnKt#constFalse()Z"

achates_tv_active_leaf "active:spec.BoolParamReturnKt#constFalse()Z:0" ["spec.BoolParamReturnKt#constFalse()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0") "spec.BoolParamReturnKt#constFalse()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturnKt#constFalse()Z") (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturnKt#constFalse()Z" (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturnKt#constFalse()Z" (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturnKt#constFalse()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturnKt#constFalse()Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturnKt#constFalse()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0") "spec.BoolParamReturnKt#constFalse()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#constFalse()Z:0") "spec.BoolParamReturnKt#constFalse()Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturnKt#constFalse()Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturnKt#constTrue()Z"

achates_tv_active_leaf "active:spec.BoolParamReturnKt#constTrue()Z:0" ["spec.BoolParamReturnKt#constTrue()Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0") "spec.BoolParamReturnKt#constTrue()Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturnKt#constTrue()Z") (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturnKt#constTrue()Z" (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturnKt#constTrue()Z" (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturnKt#constTrue()Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturnKt#constTrue()Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturnKt#constTrue()Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0") "spec.BoolParamReturnKt#constTrue()Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#constTrue()Z:0") "spec.BoolParamReturnKt#constTrue()Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturnKt#constTrue()Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturnKt#id(Z)Z"

achates_tv_active_leaf "active:spec.BoolParamReturnKt#id(Z)Z:0" ["spec.BoolParamReturnKt#id(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0") "spec.BoolParamReturnKt#id(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturnKt#id(Z)Z") (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturnKt#id(Z)Z" (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturnKt#id(Z)Z" (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturnKt#id(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturnKt#id(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturnKt#id(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0") "spec.BoolParamReturnKt#id(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#id(Z)Z:0") "spec.BoolParamReturnKt#id(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturnKt#id(Z)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBool(ZI)I"

achates_tv_active_leaf "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0" ["spec.BoolParamReturnKt#ignoreBool(ZI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0") "spec.BoolParamReturnKt#ignoreBool(ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBool(ZI)I") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBool(ZI)I" (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBool(ZI)I" (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBool(ZI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBool(ZI)I"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBool(ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0") "spec.BoolParamReturnKt#ignoreBool(ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBool(ZI)I:0") "spec.BoolParamReturnKt#ignoreBool(ZI)I"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBool(ZI)I"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBoolL(JZ)J"

achates_tv_active_leaf "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0" ["spec.BoolParamReturnKt#ignoreBoolL(JZ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0") "spec.BoolParamReturnKt#ignoreBoolL(JZ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBoolL(JZ)J") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBoolL(JZ)J" (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBoolL(JZ)J" (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBoolL(JZ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBoolL(JZ)J"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBoolL(JZ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0") "spec.BoolParamReturnKt#ignoreBoolL(JZ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#ignoreBoolL(JZ)J:0") "spec.BoolParamReturnKt#ignoreBoolL(JZ)J"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBoolL(JZ)J"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturnKt#overwrite(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0" ["spec.BoolParamReturnKt#overwrite(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0") "spec.BoolParamReturnKt#overwrite(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturnKt#overwrite(ZZ)Z") (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturnKt#overwrite(ZZ)Z" (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturnKt#overwrite(ZZ)Z" (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturnKt#overwrite(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturnKt#overwrite(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturnKt#overwrite(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0") "spec.BoolParamReturnKt#overwrite(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#overwrite(ZZ)Z:0") "spec.BoolParamReturnKt#overwrite(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturnKt#overwrite(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturnKt#pick(IZJ)Z"

achates_tv_active_leaf "active:spec.BoolParamReturnKt#pick(IZJ)Z:0" ["spec.BoolParamReturnKt#pick(IZJ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0") "spec.BoolParamReturnKt#pick(IZJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturnKt#pick(IZJ)Z") (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturnKt#pick(IZJ)Z" (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturnKt#pick(IZJ)Z" (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturnKt#pick(IZJ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturnKt#pick(IZJ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturnKt#pick(IZJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0") "spec.BoolParamReturnKt#pick(IZJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#pick(IZJ)Z:0") "spec.BoolParamReturnKt#pick(IZJ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturnKt#pick(IZJ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturnKt#second(ZZ)Z"

achates_tv_active_leaf "active:spec.BoolParamReturnKt#second(ZZ)Z:0" ["spec.BoolParamReturnKt#second(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0") "spec.BoolParamReturnKt#second(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturnKt#second(ZZ)Z") (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturnKt#second(ZZ)Z" (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturnKt#second(ZZ)Z" (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturnKt#second(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturnKt#second(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturnKt#second(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0") "spec.BoolParamReturnKt#second(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#second(ZZ)Z:0") "spec.BoolParamReturnKt#second(ZZ)Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturnKt#second(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "spec.BoolParamReturnKt#viaLocal(Z)Z"

achates_tv_active_leaf "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0" ["spec.BoolParamReturnKt#viaLocal(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0") "spec.BoolParamReturnKt#viaLocal(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.BoolParamReturnKt#viaLocal(Z)Z") (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.BoolParamReturnKt#viaLocal(Z)Z" (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.BoolParamReturnKt#viaLocal(Z)Z" (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0")

achates_tv_reads _root_.Ir.doc "spec.BoolParamReturnKt#viaLocal(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.BoolParamReturnKt#viaLocal(Z)Z"

achates_tv_route_record _root_.Ir.doc "spec.BoolParamReturnKt#viaLocal(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0") "spec.BoolParamReturnKt#viaLocal(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0") (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.BoolParamReturnKt#viaLocal(Z)Z:0") "spec.BoolParamReturnKt#viaLocal(Z)Z"

achates_tv_words _root_.Ir.doc "spec.BoolParamReturnKt#viaLocal(Z)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturnKt#constFalse()Z" _root_.spec.BoolParamReturnKt.constFalse

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturnKt#constTrue()Z" _root_.spec.BoolParamReturnKt.constTrue

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturnKt#id(Z)Z" _root_.spec.BoolParamReturnKt.id

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBool(ZI)I" _root_.spec.BoolParamReturnKt.ignoreBool

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBoolL(JZ)J" _root_.spec.BoolParamReturnKt.ignoreBoolL

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturnKt#overwrite(ZZ)Z" _root_.spec.BoolParamReturnKt.overwrite

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturnKt#pick(IZJ)Z" _root_.spec.BoolParamReturnKt.pick

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturnKt#second(ZZ)Z" _root_.spec.BoolParamReturnKt.second

achates_tv_scalar_entry _root_.Ir.doc "spec.BoolParamReturnKt#viaLocal(Z)Z" _root_.spec.BoolParamReturnKt.viaLocal

-- tv-method: "spec.BoolParamReturnKt#constFalse()Z"
-- tv-kinds: expr.const,expr.conv,op.toBool,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturnKt.constFalse.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturnKt#constFalse()Z" _root_.spec.BoolParamReturnKt.constFalse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturnKt#constTrue()Z"
-- tv-kinds: expr.const,expr.conv,op.toBool,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturnKt.constTrue.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturnKt#constTrue()Z" _root_.spec.BoolParamReturnKt.constTrue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturnKt#id(Z)Z"
-- tv-kinds: expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturnKt.id.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturnKt#id(Z)Z" _root_.spec.BoolParamReturnKt.id [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturnKt#ignoreBool(ZI)I"
-- tv-kinds: expr.conv,expr.load,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturnKt.ignoreBool.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBool(ZI)I" _root_.spec.BoolParamReturnKt.ignoreBool [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturnKt#ignoreBoolL(JZ)J"
-- tv-kinds: expr.conv,expr.load,op.ofBool,place.local,stmt.assign,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturnKt.ignoreBoolL.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturnKt#ignoreBoolL(JZ)J" _root_.spec.BoolParamReturnKt.ignoreBoolL [] [(.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturnKt#overwrite(ZZ)Z"
-- tv-kinds: expr.const,expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturnKt.overwrite.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturnKt#overwrite(ZZ)Z" _root_.spec.BoolParamReturnKt.overwrite [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturnKt#pick(IZJ)Z"
-- tv-kinds: expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturnKt.pick.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturnKt#pick(IZJ)Z" _root_.spec.BoolParamReturnKt.pick [] [(.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturnKt#second(ZZ)Z"
-- tv-kinds: expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturnKt.second.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturnKt#second(ZZ)Z" _root_.spec.BoolParamReturnKt.second [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.BoolParamReturnKt#viaLocal(Z)Z"
-- tv-kinds: expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.BoolParamReturnKt.viaLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.BoolParamReturnKt#viaLocal(Z)Z" _root_.spec.BoolParamReturnKt.viaLocal [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
