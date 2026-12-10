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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeParams#allTypes(IIIIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeParams#divJava(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeParams#divLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeParams#localDivision(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeParams#localsJava(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeParams#remBridge(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeParams#remLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesRuntimeParams#widen(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeParams#allTypes(IIIIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeParams#divJava(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeParams#divLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeParams#localDivision(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeParams#localsJava(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeParams#remBridge(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeParams#remLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesRuntimeParams#widen(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeParams#allTypes(IIIIII)I"

achates_tv_active_leaf "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0" ["spec.NamesRuntimeParams#allTypes(IIIIII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0") "spec.NamesRuntimeParams#allTypes(IIIIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeParams#allTypes(IIIIII)I") (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0") (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeParams#allTypes(IIIIII)I" (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeParams#allTypes(IIIIII)I" (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeParams#allTypes(IIIIII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeParams#allTypes(IIIIII)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeParams#allTypes(IIIIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0") "spec.NamesRuntimeParams#allTypes(IIIIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0") (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#allTypes(IIIIII)I:0") "spec.NamesRuntimeParams#allTypes(IIIIII)I"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeParams#allTypes(IIIIII)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeParams#divJava(II)I"

achates_tv_active_leaf "active:spec.NamesRuntimeParams#divJava(II)I:0" ["spec.NamesRuntimeParams#divJava(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0") "spec.NamesRuntimeParams#divJava(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeParams#divJava(II)I") (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeParams#divJava(II)I" (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeParams#divJava(II)I" (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeParams#divJava(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeParams#divJava(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeParams#divJava(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0") "spec.NamesRuntimeParams#divJava(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#divJava(II)I:0") "spec.NamesRuntimeParams#divJava(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeParams#divJava(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeParams#divLong(JJ)J"

achates_tv_active_leaf "active:spec.NamesRuntimeParams#divLong(JJ)J:0" ["spec.NamesRuntimeParams#divLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0") "spec.NamesRuntimeParams#divLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeParams#divLong(JJ)J") (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0") (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeParams#divLong(JJ)J" (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeParams#divLong(JJ)J" (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeParams#divLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeParams#divLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeParams#divLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0") "spec.NamesRuntimeParams#divLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0") (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#divLong(JJ)J:0") "spec.NamesRuntimeParams#divLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeParams#divLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeParams#localDivision(II)I"

achates_tv_active_leaf "active:spec.NamesRuntimeParams#localDivision(II)I:0" ["spec.NamesRuntimeParams#localDivision(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0") "spec.NamesRuntimeParams#localDivision(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeParams#localDivision(II)I") (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeParams#localDivision(II)I" (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeParams#localDivision(II)I" (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeParams#localDivision(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeParams#localDivision(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeParams#localDivision(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0") "spec.NamesRuntimeParams#localDivision(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#localDivision(II)I:0") "spec.NamesRuntimeParams#localDivision(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeParams#localDivision(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeParams#localsJava(JJ)J"

achates_tv_active_leaf "active:spec.NamesRuntimeParams#localsJava(JJ)J:0" ["spec.NamesRuntimeParams#localsJava(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0") "spec.NamesRuntimeParams#localsJava(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeParams#localsJava(JJ)J") (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0") (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeParams#localsJava(JJ)J" (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeParams#localsJava(JJ)J" (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeParams#localsJava(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeParams#localsJava(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeParams#localsJava(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0") "spec.NamesRuntimeParams#localsJava(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0") (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#localsJava(JJ)J:0") "spec.NamesRuntimeParams#localsJava(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeParams#localsJava(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeParams#remBridge(II)I"

achates_tv_active_leaf "active:spec.NamesRuntimeParams#remBridge(II)I:0" ["spec.NamesRuntimeParams#remBridge(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0") "spec.NamesRuntimeParams#remBridge(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeParams#remBridge(II)I") (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeParams#remBridge(II)I" (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeParams#remBridge(II)I" (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeParams#remBridge(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeParams#remBridge(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeParams#remBridge(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0") "spec.NamesRuntimeParams#remBridge(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#remBridge(II)I:0") "spec.NamesRuntimeParams#remBridge(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeParams#remBridge(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeParams#remLong(JJ)J"

achates_tv_active_leaf "active:spec.NamesRuntimeParams#remLong(JJ)J:0" ["spec.NamesRuntimeParams#remLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0") "spec.NamesRuntimeParams#remLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeParams#remLong(JJ)J") (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0") (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeParams#remLong(JJ)J" (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeParams#remLong(JJ)J" (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeParams#remLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeParams#remLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeParams#remLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0") "spec.NamesRuntimeParams#remLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0") (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#remLong(JJ)J:0") "spec.NamesRuntimeParams#remLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeParams#remLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesRuntimeParams#widen(II)I"

achates_tv_active_leaf "active:spec.NamesRuntimeParams#widen(II)I:0" ["spec.NamesRuntimeParams#widen(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0") "spec.NamesRuntimeParams#widen(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesRuntimeParams#widen(II)I") (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesRuntimeParams#widen(II)I" (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesRuntimeParams#widen(II)I" (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesRuntimeParams#widen(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesRuntimeParams#widen(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesRuntimeParams#widen(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0") "spec.NamesRuntimeParams#widen(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0") (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesRuntimeParams#widen(II)I:0") "spec.NamesRuntimeParams#widen(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesRuntimeParams#widen(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeParams#allTypes(IIIIII)I" _root_.spec.NamesRuntimeParams.allTypes

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeParams#divJava(II)I" _root_.spec.NamesRuntimeParams.divJava

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeParams#divLong(JJ)J" _root_.spec.NamesRuntimeParams.divLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeParams#localDivision(II)I" _root_.spec.NamesRuntimeParams.localDivision

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeParams#localsJava(JJ)J" _root_.spec.NamesRuntimeParams.localsJava

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeParams#remBridge(II)I" _root_.spec.NamesRuntimeParams.remBridge

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeParams#remLong(JJ)J" _root_.spec.NamesRuntimeParams.remLong

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesRuntimeParams#widen(II)I" _root_.spec.NamesRuntimeParams.widen

-- tv-method: "spec.NamesRuntimeParams#allTypes(IIIIII)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.ishl,op.isub,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRuntimeParams.allTypes.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeParams#allTypes(IIIIII)I" _root_.spec.NamesRuntimeParams.allTypes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeParams#divJava(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRuntimeParams.divJava.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeParams#divJava(II)I" _root_.spec.NamesRuntimeParams.divJava [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeParams#divLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesRuntimeParams.divLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeParams#divLong(JJ)J" _root_.spec.NamesRuntimeParams.divLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeParams#localDivision(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,op.isub,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRuntimeParams.localDivision.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeParams#localDivision(II)I" _root_.spec.NamesRuntimeParams.localDivision [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeParams#localsJava(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,op.lsub,op.lxor,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesRuntimeParams.localsJava.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeParams#localsJava(JJ)J" _root_.spec.NamesRuntimeParams.localsJava [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeParams#remBridge(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRuntimeParams.remBridge.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeParams#remBridge(II)I" _root_.spec.NamesRuntimeParams.remBridge [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeParams#remLong(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesRuntimeParams.remLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeParams#remLong(JJ)J" _root_.spec.NamesRuntimeParams.remLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesRuntimeParams#widen(II)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.l2i,op.lmul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesRuntimeParams.widen.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesRuntimeParams#widen(II)I" _root_.spec.NamesRuntimeParams.widen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
